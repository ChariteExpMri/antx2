
%% #k Import arbitrary files into animal directories of an ANTx project
% The names of the files to be imported (in any file format) must at least
% partially match the names of the corresponding animal directories.
%
%% #by   PARAMETERS:   
% 'files'        - select files to import into animal directories of the ANTx project
%                - files can be of any format
%                - filenames must at least partially match the corresponding animal directory names
%                - file-to-directory assignments can be reviewed and modified via the GUI
% 'renamestring' - (optional) specify a new filename to be used for the copied file
%                - leave empty to retain the original filename
%                - default: ''
% 'makelogfile'  - (optional) create a log file
%                - the log file ('importfiles<date>.txt', example: importfiles2026-12-15__15-43-40.txt)
%                  is stored in the ANTx study directory and documents the correspondence
%                  between source and destination files as well as the copy status
%% #by   RUN:   
% ximportfiles(1) or ximportfiles ... open PARAMETER_GUI
% ximportfiles(0,z)              ... without GUI, z is the predefined parameter structure
% ximportfiles(1,z)              ... with GUI, z is the predefined parameter structure
%
%% #by   EXAMPLES:  
%% example-1: import these files to corresponding animal-DIRs
% z=[];                                                                                                                                                                                                                                                       
% z.files        = { '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009925.nii'         % % files to import                                                              
%                    '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009925.nii.gz'                                                                                       
%                    '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009926.nii'                                                                                          
%                    '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009926.nii.gz'                                                                                       
%                    '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009927.bum'                                                                                          
%                    '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009927.nii'                                                                                          
%                    '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009927.nii.gz'                                                                                       
%                    '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009927.txt'                                                                                          
%                    '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009927.xlsx' };                                                                                      
% z.renamestring = '';                                                                                                                                               % % (optional) enter a new filename for the new NIFTI-file                       
% ximportfiles(1,z);  
%% example-1: import files with additional string in filename , i.e. no exact match with animal-dir
%% necessary (here, files will be copied to animal-dir "20260902AB_AME009925_1") 
% z=[];                                                                                                                                                                                                                                                       
% z.files        = { '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009925__AD12000 - Copy.nii'      % % files to import                                                 
%                    '\\CHarite.de\Centren\AG\AG-TierMRT\Daten-2\Imaging\AG_Meisel\2026_longterm_stroke\1month\24h_T2w\_importDiverseFiles\20260902AB_AME009925__adc123.nii' };                                                                               
% z.renamestring = '';                                                                                                                                                                    % % (optional) enter a new filename for the new NIFTI-file          
% z.makelogfile  = [1];                                                                                                                                                                   % % (optional) make logfile                                         
% ximportfiles(1,z); 

%    
function ximportfiles(showgui,x)





% ==============================================
%%   inputs
% ===============================================
if exist('showgui')==0 || isempty(showgui) ;    showgui=1                ;end
if exist('x')==0                           ;    x=[]                     ;end
if exist('pa')==0      || isempty(pa)      ;    pa=antcb('getsubjects')  ;end
if ischar(pa);                      pa=cellstr(pa);   end
if isempty(x) || ~isstruct(x)  ;  %if no params spezified open gui anyway
    showgui  =1   ;
    x=[]          ;
end

global an
padat=an.datpath;
mainDir=fileparts(padat);
mdirs=antcb('getallsubjects');

% ==============================================
%%     PARAMETER-gui
% ===============================================

p={...                        '' ''
    'files'           ''              'files to import'                              {@getExternalFiles,mainDir}
    'renamestring'    ''   '(optional) enter a new filename for the new NIFTI-file'             {'test.nii' 'ADCmask.nii' 'CBFmask.nii' '_mask.nii'}
    'makelogfile'     [1]          '(optional) make logfile'   'b'
  };

p=paramadd(p,x);%add/replace parameter
if showgui==1
    [m z ]=paramgui(p,'uiwait',1,'close',1,'editorpos',[.03 0 1 1],...
        'figpos',[.15 .3 .8 .3 ],'title',[ 'Import-files [' mfilename '.m]'],'info',{@uhelp,[ mfilename '.m']}  );
    if isempty(m); return; end
    fn=fieldnames(z);
    z=rmfield(z,fn(regexpi2(fn,'^inf\d')));
else
    z=param2struct(p);
end


% ==============================================
%%   BATCH
% ===============================================
xmakebatch(z,p, mfilename);

% ==============================================
%% PROC
% ===============================================
cprintf('*[0 0 1]', [ ' [Import files]' '\n']);
z.mdirs=mdirs;
z=Files_toDirs(z);    %%  proc-1: assign files to animal-dirs
o.log={};
for i=1:size(z.file2dirAssign,1)
    o=proc_importfile(z,i,o);
end

if z.makelogfile==1
    if ~isempty(o.log)
        pa_study=fileparts(fileparts(z.mdirs{1}));
        logfile=  fullfile(pa_study,[ 'importfiles'  datestr(now,'yyyy-mm-dd__HH-MM-SS')   '.txt' ]);
        pwrite2file(logfile,o.log);
        showinfo2([' log-file'],logfile);
    end
end

cprintf('*[0 0 1]', ['Done\n']);

% ==============================================
%%   test delete files
% ===============================================
if 0
    a=preadfile(logfile); a=a.all;
    newfiles=a(regexpi2(a,'output:'));
    outfiles=regexprep(newfiles,'.*output:','');
    for i=1:length(outfiles)
        exist(outfiles{i})
         delete(outfiles{i})
    end
end



% ==============================================
%%   subs
% ===============================================
function o=proc_importfile(z,idx,o)
%% ===============================================


f1        = z.file2dirAssign{idx,1}; %obj-file
animaldir = z.file2dirAssign{idx,2}; %animalDir

if ~isempty(regexpi(f1,'.nii.gz$'))
    f0=regexprep(f1,'.nii.gz$','');
    [paout nameout  ]=fileparts(f0);
    ext='.nii.gz';
else
    [paout nameout ext ]=fileparts(f1);
end

if ~isempty(char(z.renamestring))
    f2=char(z.renamestring);
    if ~isempty(regexpi(f2,'.nii.gz$'))
        f0=regexprep(f2,'.nii.gz$','');
        [~, nameout  ]=fileparts(f0);
    else
        [~,nameout]   =fileparts( f2);
    end
    
end

fo1=fullfile( animaldir, [ nameout ext] );
disp([ '[' num2str(idx) '] input : '  f1  ]);
disp([ '[' num2str(idx) '] output: '  fo1  ]);
copyfile(f1,fo1,'f');
o.log(end+1,1)={[ '[' num2str(idx) '] input:'   f1   ]};
o.log(end+1,1)={[ '[' num2str(idx) '] output:'  fo1  ]};
if exist(fo1)==2;
    status='copied';
    showinfo2([' imported file'],fo1);
else
    status='failed';
    disp([' import failed for: fo1 ' ])
end
o.log(end+1,1)={[ '[' num2str(idx) '] status:'  status  ]};



return






function z=Files_toDirs(z)
%% ==========[ obj-to-dir-assignment]=====================================
z.file2dirAssign=[];

[pamain2,name2, ext2] =fileparts2(z.files);
objfiles=cellfun(@(a,b){[ a b]}, name2, ext2);
[pamainDat,animalDir, ]    =fileparts2(z.mdirs);

o=gui_assign(objfiles ,animalDir,'ndirs',1,'matchtype',3,'wait',1,...
    'hdr_in','obj-files','hdr_out','animalDirs',...
    ...
    'figtitle','[step-1] Assign oBJfiles to animalDirs');

if isempty(o); disp('..proc cancelled...'); return; end
t1=stradd(o(:,1),[pamain2{1} filesep],[1]);
t2=stradd(o(:,2),[pamainDat{1} filesep],[1]);
z.file2dirAssign=[t1 t2];

function o=getExternalFiles(mainDir)
%% ==========[ gui:obj-file selection]=====================================

o='';
msg={'IMPORT EXTERNAL FILES' };
% try
%     if isfield(x,'obj_files')
%         fi2imp= x.obj_files;
%         if ischar(fi2imp); fi2imp=cellstr(fi2imp); end
%     end
% end
%
% if exist('fi2imp')==0
%     %     [maskfi,sts] = cfg_getfile2(inf,'image',msg,[],prefdir,'img');
[fi2imp,sts] = cfg_getfile2(inf,'any',msg,[],mainDir,'.*');
% end
if isempty(char(fi2imp)); return ; end
o=fi2imp ;





















