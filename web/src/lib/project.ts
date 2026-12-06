export interface ProjectSource {
  name: string;
  content: string;
}

export interface StudioProject {
  format: 'mpl-studio-project';
  version: 1;
  name: string;
  entry: string;
  files: ProjectSource[];
}

export function isProjectSourceName(name: string): boolean {
  return name.endsWith('.mpl') && name.split('/').every((segment) =>
    /^[a-zA-Z0-9_][a-zA-Z0-9_.-]*$/.test(segment) && !segment.endsWith('.') &&
    !/^(con|prn|aux|nul|com[0-9]|lpt[0-9])(?:\.|$)/i.test(segment),
  );
}

export function parseProject(text: string): StudioProject {
  const project = JSON.parse(text) as Partial<StudioProject> | null;
  if (!project || project.format !== 'mpl-studio-project' || project.version !== 1 ||
      typeof project.name !== 'string' || !project.name.trim() ||
      typeof project.entry !== 'string' || !Array.isArray(project.files)) {
    throw new Error('Invalid MPL project manifest');
  }
  const names = new Set<string>();
  for (const file of project.files) {
    if (!file || typeof file.name !== 'string' || !isProjectSourceName(file.name) ||
        typeof file.content !== 'string' || names.has(file.name.toLowerCase())) {
      throw new Error('Invalid or duplicate MPL project source path');
    }
    names.add(file.name.toLowerCase());
  }
  if (!project.files.some((file) => file.name === project.entry)) {
    throw new Error('The MPL project entry is missing');
  }
  return project as StudioProject;
}

type DirectoryPicker = (options: { mode: 'read' | 'readwrite' }) =>
  Promise<FileSystemDirectoryHandle>;

export function projectFolderPicker(): DirectoryPicker | undefined {
  const picker = (window as Window & { showDirectoryPicker?: DirectoryPicker }).showDirectoryPicker;
  return picker?.bind(window);
}

const manifestName = 'mpl-project.json';

async function sourceHandle(directory: FileSystemDirectoryHandle, name: string, create: boolean) {
  const segments = name.split('/');
  const leaf = segments.pop()!;
  for (const segment of segments) {
    directory = await directory.getDirectoryHandle(segment, { create });
  }
  return directory.getFileHandle(leaf, { create });
}

export async function openProjectFolder(directory: FileSystemDirectoryHandle): Promise<StudioProject> {
  const manifest = await directory.getFileHandle(manifestName);
  const project = parseProject(await (await manifest.getFile()).text());
  const files = await Promise.all(project.files.map(async ({ name }) => {
    const source = await sourceHandle(directory, name, false);
    return { name, content: await (await source.getFile()).text() };
  }));
  return { ...project, files };
}

export async function saveProjectFolder(
  directory: FileSystemDirectoryHandle, project: StudioProject, replace: boolean,
) {
  const owned = new Set<string>();
  if (replace) {
    const handle = await directory.getFileHandle(manifestName);
    const previous = parseProject(await (await handle.getFile()).text());
    for (const file of previous.files) owned.add(file.name);
    owned.add(manifestName);
  }
  for (const name of [manifestName, ...project.files.map((file) => file.name)]) {
    if (owned.has(name)) continue;
    try {
      await sourceHandle(directory, name, false);
    } catch (error) {
      if (error instanceof DOMException && error.name === 'NotFoundError') continue;
      throw error;
    }
    throw new Error('The selected folder already contains ' + name);
  }
  const manifest = { ...project, files: project.files.map(({ name }) => ({ name, content: '' })) };
  for (const { name, content } of [...project.files, {
    name: manifestName, content: JSON.stringify(manifest, null, 2),
  }]) {
    const handle = await sourceHandle(directory, name, true);
    const writer = await handle.createWritable();
    try {
      await writer.write(content);
      await writer.close();
    } catch (error) {
      await writer.abort().catch(() => undefined);
      throw error;
    }
  }
}
