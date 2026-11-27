function snips_input1

snips
return


%% #################################################
% cmd
% open Antx-GUI and load project
ant;
antcb('load',  fullfile(pwd,'proj.m'  ))  ;

% close Antx-GUI
antcb('close')

% close Antx-GUI & exit from snips-GUI
snips('close');
antcb('close'); exit
% _____________________________
% update Antx-GUI from github
updateantx(2);
% _____________________________
% OPEN GUI WITH LAST LOGGED SESSIONS --> SELECT ONE TO LOAD THE PROJECT
anthistory
% show list of last ANTx project-files in CMD-window as loadable hyperlinks
antcb('load','l')  % 'l'/'last'    : show list of last modified projectfiles (across studies)
% load newest/last modified projectfile in path
antcb('load','n') % 'n'/'newest'  : load newest/last modified projectfile in path


%% #################################################
% cmd
% programatically create a project 

% ==============================================
%%  [1] create-mouse project  (ABA CCFv3, 2017)
% ==============================================
%------[from my f_drive]---------
makeproject('projectname',fullfile(pwd,'proj.m'), 'voxsize',[.07 .07 .07],...
    'wa_refpath','f:\anttemplates\mouse_Allen2017HikishimaLR',...
    'wa_species','mouse')
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

%------[windows-server]---------
makeproject('projectname',fullfile(pwd,'proj.m'), 'voxsize',[.07 .07 .07],...
    'wa_refpath','D:\MATLAB\anttemplates\mouse_Allen2017HikishimaLR',...
    'wa_species','mouse')
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

% ==============================================
%%  [2] create-chicken project 
% ==============================================
patemp='F:\generate_anttemplates\japanesequail\final_version\chicken_v5'
makeproject('projectname',fullfile(pwd,'proj.m'),...
    'wa_refpath',patemp)

antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

antcb('setpreorientation',5); %  %set pre-orientation

% ==============================================
%%  [3] create-SIGMA-RAT project 
% ==============================================
%------[ my f_drive]---------
makeproject('projectname',fullfile(pwd,'proj.m'),...
    'wa_refpath','f:\anttemplates\rat_SIGMA_RAT')
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"


%------[windows-server]---------
makeproject('projectname',fullfile(pwd,'proj.m'),...
    'wa_refpath','D:\MATLAB\anttemplates\rat_SIGMA_RAT')
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"





%% #################################################
% cmd
% set specifc parameters of projectfile
%EXAMPLES: 
%---------------
%   [1]: change name of the ANTx-project
     antcb('set','project','project_123');
     
%   [2]: change preorientiation ('orienttype'-parameter)
     antcb('set','wa.orientType',12);
     
%   [3]: change skullstripping method
     antcb('set','usePriorskullstrip',6);
     
%   [4]: change preorientiation anf skullstripping method
     antcb('set','wa.orientType',1,'wa.usePriorskullstrip',7);


%% #################################################
% cmd
% open Antx-history

uhelp(anth) ;
%% #################################################
% cmd
% costumize matlab-session
antcb('cwcol',[1 .94 .87]); 
antcb('cwname','paul works here');

%% #################################################
% misc
% export files ( no need to load a specific ANTx-study  before
% export 't2.nii' and 'mt2.nii' from study, keep existing data-structure, no GUI
% ist 1st arg to [1] to open GUI
% 
z=[];                                                                                                                                                                                                                                 
z.sourcePath          = 'H:\Daten-2\Imaging\AG_Harms\2025_Psychedelics_rsMRI_DTI\dat';     %% source path                                                                            
z.fileNames           = {'t2.nii','mt2.nii'};                                              %% recoursively find these files in "sourcePath"                                                                        
z.destinationPath     = 'C:\Users\SVC-AG-TierMRT\Desktop\invivo_psych';                    %% destination path to export files                                                                                                                                           % % boolean, [1] write a logfile "export+timestamp.txt" [0] write no logfile                                                               
exportfiles(0,z);    

%% #################################################
% misc
% make subgroup-excelfiles
% The excelfile 'groups.xlsx' contains >2 groups: Here 3 groups with names "A",'B','C'). 
% Create new groupfiles (xlsx-files) containing only two groups
% resulting files: 'ga_01#A__VS__B.xlsx','ga_02#A__VS__C.xlsx', 'ga_03#B__VS__C.xlsx'
%
z=[];                                                                                                                                                                              
z.groupfile    = 'F:\data10\invivo\groups.xlsx';                              % % group-assignment file (Excel-file)                                                               
z.sheetIdx     = [1];                                                         % % sheet number with animal-IDs and group-assignment/factors                                        
z.col_animal   = [1];                                                         % % column index with ANIMAL-IDs                                                                     
z.col_group    = [2];                                                         % % column index/indices with groups/factors                                                         
z.keepRowType  = [1];                                                         % % keep row Information: [1]no [2]keep old factors [3]keep all [4]keep all except of old factors    
z.compType     = 'all';                                                       % % group comparison type ["all"]: make all essenial comparisons,["gui"]: specify comparisons via GIU
z.compFile     = '';                                                          % % only if "compType" is "file": select textfile with comparisons here (see help)                   
z.simulate     = [0];                                                         % % simulate output: [1]just show output, don't write file; [1] write excelfiles                     
z.outdir       = 'groups';                                                    % % output-folder, if empty, files are stored in "groupfile"-folder                                  
z.outputprefix = 'ga_';                                                       % % prefix of resulting excelfile(s)                                                                 
z.addcounter   = [1];                                                         % % add a numeric counter to the filename-prefix                                                     
xgroupassigfactorial(0,z);                                                                                                                                                         

%% #################################################
% misc
% Create DTI-ATLAS using specified regions
% Regions with identical new IDs will be merged (column New ID below)
% CONTENT OF THE INPUT REGIONS-FILE "regions_GM_atlasV2.xlsx":
% -------------------------------------------------------------------------------------------------------------------------
%                                                          Region  colHex       colRGB     ID  Children  New ID  hemisphere
%                                             Subthalamic nucleus  0000FF      0 0 255      3       NaN       2         NaN
%                          Molecular cell layer of the cerebellum  FFFF01    255 255 1      4       NaN       3         NaN
%                                         Cerebellum, unspecified  00FFFF    0 255 255      5       NaN       3         NaN
%                                          Entopeduncular nucleus  1AE7FF   26 231 255     32       NaN       7         NaN
%                                                   Septal region  FF0800      255 8 0     40       NaN       9         NaN
%                                                Cingulate area 2  1D68EB   29 104 235     10       NaN      10         NaN
%                                                Cingulate area 1  008080    0 128 128    411       NaN      10         NaN
%                                          Brainstem, unspecified  9953FF   153 83 255     47       NaN      12         NaN
%                                Hypothalamic region, unspecified  E278A1  226 120 161     48       NaN      13         NaN
%               Superficial gray layer of the superior colliculus  5600DD     86 0 221     50       NaN      14         NaN
%                        Deeper layers of the superior colliculus  E1970F   225 151 15     55       NaN      14         NaN
%                                             Periaqueductal gray  07FF59     7 255 89     51       NaN      15         NaN
%                                                  Pontine nuclei  00D70B     0 215 11     58       NaN      18         NaN
%                                    Parataenial thalamic nucleus  CD0006      205 0 6    211       NaN      21         NaN
%   ... AND SO ON....
%                                            Endopiriform nucleus  010A64     1 10 100    500       NaN      85         NaN
%                          Nucleus of the lateral olfactory tract  E6B843   230 184 67    502       NaN      86         NaN
%        Paraventricular thalamic nuclei (anterior and posterior)  9C3333    156 51 51    242       NaN      87         NaN
% -------------------------------------------------------------------------------------------------------------------------

z=[];                                                                                                                                                                                                                             
z.atlas               = 'F:\data11\jason_gm_atlas_v2\templates\ANO.nii';             % % select ATLAS (must be a NIFTI-file, such as "ANO.nii" in template folder)                                                                
z.excelfile           = 'F:\data11\jason_gm_atlas_v2\GM_atlasV2\regions_GM_atlasV2.xlsx';     % % select modified ANO.xlsx file (corresponding, but modified EXCELFILE of the "atlas")                                                     
z.columnNewID         = [6];                                                         % % excelfile column containing the new IDs (column index)                                                                                   
z.columnHemispherType = [7];                                                         % % excelfile column containing the hemisphere Type (column index)                                                                           
z.columnNewRegionName = 'none';                                                      % % (optional)excelfile column containing new Region names (use "none" or column index)                                                      
z.hemisphereIDstyle   = 'successive';                                                % % for hemispeheric separation, define right hemispheric ID-offset {successive|gap100|gap1000|gap2000} or a numeric value                   
z.outputName          = 'atlas_GM_v2';                                                 % % filename (string) of the output file"                                                                                                    
z.outputDir           = '';                                                          % % select outputdirectory, if empty output is stored where "excelfile" is located                                                           
z.makeHTML            = [1];                                                         % % create HTML-file to check regions                                                                                                        
z.saveMasksSeparately = [0];                                                         % % {0|1} save output masks as separate NIFTIs, (0) single NIFTI (1) multiple NIFTIs                                                         
z.saveSingleMasks     = [0];                                                         % % for DEBUGGING {0|1}: (1) saves also the input-regions as separate masks (in new created subfolder)                                       
z.singleMasksType     = [3];                                                         % % for INPUT-regions, specify single mask value {1|2|3}: (1) binary,(2) new ID ,(3) both as separate outputs ("saveSingleMasks" must be "1")
xexcel2atlas(0,z);

%% #################################################
% misc
% use checkpoint-system                 

% The checkpoint system allows tracking the files present in each animal
% folder at different processing stages. It can be used to identify newly
% generated files and to safely return to an earlier processing state.
% Each checkpoint stores the current FILE SET of every animal folder in
% "checkpoint.mat". The files themselves are not copied or backed up.
% IMPORTANT:
%   - A checkpoint records WHICH files exist, not their contents.
%   - "restore" deletes files that were created after the selected
%     checkpoint.
%   - Existing files are NOT reverted to an earlier version.
%   - checkpoint.mat is maintained automatically and is excluded from
%     the recorded file set.
%
% EXAMPLE WORKFLOW:
%   [1]  make project
%   [2]  import some Bruker-data
%   [3]  set checkpoint-1
%   [4]  create new files (here: synthetically)
%   [5]  check for new files since checkpoint-1
%   [6]  set checkpoint-2
%   [7]  show files newly created between checkpoint-1 and checkpoint-2
%   [8]  SIMULATE restore of checkpoint-1
%   [9]  restore checkpoint-1 and delete all newer files
%   [10] delete all checkpoint information
%
% See the individual sections below for the commands and their output.
%

% ==============================================
%%  [1] make project
% ===============================================
cf;clear

%------[from my f_drive]---------
makeproject('projectname',fullfile(pwd,'proj.m'), 'voxsize',[.07 .07 .07],...
    'wa_refpath','f:\anttemplates\mouse_Allen2017HikishimaLR',...
    'wa_species','mouse')
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

% ==============================================
%%  [2] import some Bruker-data
% ===============================================
v.paraw='F:\data7\brukerImport_revisited\raw';

w1=xbruker2nifti(v.paraw,0,[],[],'gui',0,'show',1);
% FILTER and DISPLAY a list of Bruker files
protocol='T2_Turbo';
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',...
    {'protocol',protocol});
%import files of w2
xbruker2nifti(w2,0,[],[],'gui',0,'show',0);

dispfiles('flt','.*');
% ------------------------------------------------------------------------------------------------
% FILE x FOLDER
% ------------------------------------------------------------------------------------------------
%                                      counts  2021517_aj_T13_277_40G_1  2021517_aj_T7_271_40G_1
%                                      ======  ========================  =======================
% counts                                       2/2                       2/2
%                                      ======  ========================  =======================
% 03_T2_TurboRARE.nii                  2/2     +                         +
% logImport_01-Oct-2026__16-08-59.log  2/2     +                         +
% ------------------------------------------------------------------------------------------------

% ==============================================
%%  [3] set 1st checkpoint
% ===============================================
antcb('checkpoint',1);
q=antcb('checkpoint','show');
disp(char(plog([],[q.ht;q.t],0,'checkpoints')));

%  ----------------------------------------------------------------------------------------------------------
% checkpoints
% ----------------------------------------------------------------------------------------------------------
%     idx                    animal  checkpointNo                                 file                  date
%       1  2021517_aj_T13_277_40G_1             1                  03_T2_TurboRARE.nii  01-Oct-2026 16:09:00
%       1  2021517_aj_T13_277_40G_1             1  logImport_01-Oct-2026__16-08-59.log  01-Oct-2026 16:09:00
%       2   2021517_aj_T7_271_40G_1             1                  03_T2_TurboRARE.nii  01-Oct-2026 16:08:58
%       2   2021517_aj_T7_271_40G_1             1  logImport_01-Oct-2026__16-08-59.log  01-Oct-2026 16:09:00
% ----------------------------------------------------------------------------------------------------------


% ==============================================
%% [4] create new files...here synthetically
% ===============================================
ext={'.txt' ,'.csv' ,'.mat'};
mdirs = antcb('getallsubjects');
for i=1:length(mdirs)
    for j=1:length(ext)
        a=rand(10);
        F1=fullfile(mdirs{i}, ['__bla_' regexprep(datestr(now),{':',' '},{'_'})   ext{j}] );
        switch(ext{j})
            case {'.txt' ,'.csv'}
                pwrite2file(F1,a);
            case '.mat'
                save(F1, 'a');
        end
        showinfo2('file:',F1);
    end
end
dispfiles('flt','.*');
% ------------------------------------------------------------------------------------------------
% FILE x FOLDER
% ------------------------------------------------------------------------------------------------
%                                      counts  2021517_aj_T13_277_40G_1  2021517_aj_T7_271_40G_1
%                                      ======  ========================  =======================
% counts                                       6/6                       6/6
%                                      ======  ========================  =======================
% 03_T2_TurboRARE.nii                  2/2     +                         +
% __bla_01-Oct-2026_16_11_03.csv       2/2     +                         +
% __bla_01-Oct-2026_16_11_03.mat       2/2     +                         +
% __bla_01-Oct-2026_16_11_03.txt       2/2     +                         +
% checkpoint.mat                       2/2     +                         +
% logImport_01-Oct-2026__16-08-59.log  2/2     +                         +
% ------------------------------------------------------------------------------------------------


% ==============================================
%%  [5] check if new files are generated since last checkpoint
% ===============================================
q=antcb('checkpoint','check');
disp(char(plog([],[q.ht;q.t],0,'newfiles')));
%
% -----------------------------------------------------------------------------------------------
% newfiles
% -----------------------------------------------------------------------------------------------
%     idx                    animal  status                            file                  date
%       1  2021517_aj_T13_277_40G_1     new  __bla_01-Oct-2026_16_11_03.csv  01-Oct-2026 16:11:04
%       1  2021517_aj_T13_277_40G_1     new  __bla_01-Oct-2026_16_11_03.mat  01-Oct-2026 16:11:04
%       1  2021517_aj_T13_277_40G_1     new  __bla_01-Oct-2026_16_11_03.txt  01-Oct-2026 16:11:04
%       2   2021517_aj_T7_271_40G_1     new  __bla_01-Oct-2026_16_11_03.csv  01-Oct-2026 16:11:04
%       2   2021517_aj_T7_271_40G_1     new  __bla_01-Oct-2026_16_11_03.mat  01-Oct-2026 16:11:04
%       2   2021517_aj_T7_271_40G_1     new  __bla_01-Oct-2026_16_11_03.txt  01-Oct-2026 16:11:04
% -----------------------------------------------------------------------------------------------

% ==============================================
%%  [6] set new checkpoint:  checkpoint-2
% ===============================================
antcb('checkpoint',2);
q=antcb('checkpoint','show'); %show all checkpoints
disp(char(plog([],[q.ht;q.t],0,'checkpoints')));
% ----------------------------------------------------------------------------------------------------------
% checkpoints
% ----------------------------------------------------------------------------------------------------------
%     idx                    animal  checkpointNo                                 file                  date
%       1  2021517_aj_T13_277_40G_1             1                  03_T2_TurboRARE.nii  01-Oct-2026 16:09:00
%       1  2021517_aj_T13_277_40G_1             1  logImport_01-Oct-2026__16-08-59.log  01-Oct-2026 16:09:00
%       1  2021517_aj_T13_277_40G_1             2                  03_T2_TurboRARE.nii  01-Oct-2026 16:09:00
%       1  2021517_aj_T13_277_40G_1             2       __bla_01-Oct-2026_16_11_03.csv  01-Oct-2026 16:11:04
%       1  2021517_aj_T13_277_40G_1             2       __bla_01-Oct-2026_16_11_03.mat  01-Oct-2026 16:11:04
%       1  2021517_aj_T13_277_40G_1             2       __bla_01-Oct-2026_16_11_03.txt  01-Oct-2026 16:11:04
%       1  2021517_aj_T13_277_40G_1             2  logImport_01-Oct-2026__16-08-59.log  01-Oct-2026 16:09:00
%       2   2021517_aj_T7_271_40G_1             1                  03_T2_TurboRARE.nii  01-Oct-2026 16:08:58
%       2   2021517_aj_T7_271_40G_1             1  logImport_01-Oct-2026__16-08-59.log  01-Oct-2026 16:09:00
%       2   2021517_aj_T7_271_40G_1             2                  03_T2_TurboRARE.nii  01-Oct-2026 16:08:58
%       2   2021517_aj_T7_271_40G_1             2       __bla_01-Oct-2026_16_11_03.csv  01-Oct-2026 16:11:04
%       2   2021517_aj_T7_271_40G_1             2       __bla_01-Oct-2026_16_11_03.mat  01-Oct-2026 16:11:04
%       2   2021517_aj_T7_271_40G_1             2       __bla_01-Oct-2026_16_11_03.txt  01-Oct-2026 16:11:04
%       2   2021517_aj_T7_271_40G_1             2  logImport_01-Oct-2026__16-08-59.log  01-Oct-2026 16:09:00
% ----

% ==============================================
%%  [7] show only the new files since checkpoint-1
% ===============================================
q=antcb('checkpoint','show','2n');
disp(char(plog([],[q.ht;q.t],0,'newfiles')));

% -----------------------------------------------------------------------------------------------------
% newfiles
% -----------------------------------------------------------------------------------------------------
%     idx                    animal  checkpointNo                            file                  date
%       1  2021517_aj_T13_277_40G_1             2  __bla_01-Oct-2026_16_11_03.csv  01-Oct-2026 16:11:04
%       1  2021517_aj_T13_277_40G_1             2  __bla_01-Oct-2026_16_11_03.mat  01-Oct-2026 16:11:04
%       1  2021517_aj_T13_277_40G_1             2  __bla_01-Oct-2026_16_11_03.txt  01-Oct-2026 16:11:04
%       2   2021517_aj_T7_271_40G_1             2  __bla_01-Oct-2026_16_11_03.csv  01-Oct-2026 16:11:04
%       2   2021517_aj_T7_271_40G_1             2  __bla_01-Oct-2026_16_11_03.mat  01-Oct-2026 16:11:04
%       2   2021517_aj_T7_271_40G_1             2  __bla_01-Oct-2026_16_11_03.txt  01-Oct-2026 16:11:04
% -----------------------------------------------------------------------------------------------------
%
% ==============================================
%%  [8] SIMULATE:  restore checkpoint-1, i.e. simulate deleting all newer files
% ===============================================
antcb('checkpoint','restore',1,'simulate',1)

% from "2021517_aj_T13_277_40G_1":
%  ...simulate:delete: __bla_01-Oct-2026_16_11_03.csv
%  ...simulate:delete: __bla_01-Oct-2026_16_11_03.mat
%  ...simulate:delete: __bla_01-Oct-2026_16_11_03.txt
% from "2021517_aj_T7_271_40G_1":
%  ...simulate:delete: __bla_01-Oct-2026_16_11_03.csv
%  ...simulate:delete: __bla_01-Oct-2026_16_11_03.mat
%  ...simulate:delete: __bla_01-Oct-2026_16_11_03.txt


% ==============================================
%%  [9] restore checkpoint-1, i.e. delete all newer files
% ===============================================
antcb('checkpoint','restore',1);
q=antcb('checkpoint','show');
disp(char(plog([],[q.ht;q.t],0,'checkpoints')));

% ----------------------------------------------------------------------------------------------------------
% checkpoints
% ----------------------------------------------------------------------------------------------------------
%     idx                    animal  checkpointNo                                 file                  date
%       1  2021517_aj_T13_277_40G_1             1                  03_T2_TurboRARE.nii  01-Oct-2026 16:09:00
%       1  2021517_aj_T13_277_40G_1             1  logImport_01-Oct-2026__16-08-59.log  01-Oct-2026 16:09:00
%       2   2021517_aj_T7_271_40G_1             1                  03_T2_TurboRARE.nii  01-Oct-2026 16:08:58
%       2   2021517_aj_T7_271_40G_1             1  logImport_01-Oct-2026__16-08-59.log  01-Oct-2026 16:09:00
% ----------------------------------------------------------------------------------------------------------

% ==============================================
%%  [10] delete entire checkpoint INFORMATION
% ===============================================

dispfiles('flt','.*');
% ------------------------------------------------------------------------------------------------
% FILE x FOLDER
% ------------------------------------------------------------------------------------------------
%                                      counts  2021517_aj_T13_277_40G_1  2021517_aj_T7_271_40G_1
%                                      ======  ========================  =======================
% counts                                       3/3                       3/3
%                                      ======  ========================  =======================
% 03_T2_TurboRARE.nii                  2/2     +                         +
% checkpoint.mat                       2/2     +                         +
% logImport_01-Oct-2026__16-08-59.log  2/2     +                         +
% ---

antcb('checkpoint','del')
dispfiles('flt','.*');

% ------------------------------------------------------------------------------------------------
% FILE x FOLDER
% ------------------------------------------------------------------------------------------------
%                                      counts  2021517_aj_T13_277_40G_1  2021517_aj_T7_271_40G_1
%                                      ======  ========================  =======================
% counts                                       2/2                       2/2
%                                      ======  ========================  =======================
% 03_T2_TurboRARE.nii                  2/2     +                         +
% logImport_01-Oct-2026__16-08-59.log  2/2     +                         +
% ------------------------------------------------------------------------------------------------















%% #################################################
% file-conversion
% convert an IMG/HDR file to NIfTI format, and replace the header of a mask image
% with the header from the corresponding structural image

pa=pwd
fi1=fullfile(pa,'20250313MO_SCI_Ko01_sag.img');
fi2=fullfile(pa,'20250313MO_SCI_Ko01_sag_masklesion.img');
[ha a]=rgetnii(fi1);
[hb b]=rgetnii(fi2);

fo1=fullfile(pa,'t2.nii');
fo2=fullfile(pa,'mask.nii');
rsavenii(fo1, ha, a, 64);  %safe 'fi1' as NIFTI
rsavenii(fo2, ha, b, 64);  %safe 'fi2' as NIFTI & replace header, using [ha] from 'fi1'

%% #################################################
% file-conversion
% convert all obj-files file from folder 'path_files' and it's source (img/hdr) to NIFTI
path_files='H:\Daten-2\Imaging\AG_Eickholt_SCI\segmentation'
suffix='_mask';
cd(path_files);
[t,sts] = spm_select(inf,'any','Select analyze-files to convert to NIFTI ',[],path_files,...
    '.*.obj');
t=cellstr(t);
if isempty(t); return; end
for i=1:size(t,1)
    objfile   = t{i};
    [pam name ext]=fileparts(objfile);
    [ho o]    = obj2nifti(objfile);
    imgfile   = fullfile(pam, [name '.img' ]);
    [ha a]    = rgetnii(imgfile);
    a         = flipud(a);
    Fo1       = fullfile(pam, [name '.nii' ]);
    rsavenii(Fo1, ha,a, 16);
    %showinfo2([ 'file' ] ,Fo1);
    Fo2       = fullfile(pam, [name suffix '.nii' ]);
    o2        = flipdim(flipdim(o,1),2);
    rsavenii(Fo2, ha,o2, 16);
    showinfo2([ 'file' ] ,Fo1,Fo2,13);
end



%% #################################################
% Bruker import
% import a single Bruker-File AND RENAME FILE DIRECTLY

v.study=antcb('getstudypath')
v.paraw=fullfile(v.study,'raw')
w1=xbruker2nifti(v.paraw,0,[],[],'gui',0,'show',1); %GET ALL Bruker raw-data files

%FILTER ONLY THE TURBORARE
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol','TurboRARE'});

%% OPTION-1: output-file with orignal name ('03_T2_TurboRARE.nii')
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0);

%% OPTION-2: output file with orignal name + ExperimentNumber+ProcessingNumber ('03_T2_TurboRARE_2_1.nii')
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0,'ExpNo_File',1,'PrcNo_File',1)

%% OPTION-3: rename turborare as 't2.nii'
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0,'outname','t2.nii');

%% OPTION-4:  rename turborare and add ExperimentNumber+ProcessingNumber, output is: 't2_2_1.nii'
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0,'outname','t2.nii','ExpNo_File',1,'PrcNo_File',1);

%% OPTION-5: rename turborare as 't2.nii' but write only if file did not exist before
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0,'outname','t2.nii','overwrite',0);

%% #################################################
% Bruker import
% import Bruker TURBORARE from missing animals, rename it and register those animals to standard space

v.study      =antcb('getstudypath');   %study-folder
v.paraw      =fullfile(v.study,'raw'); %Bruker-rawdata-folder
cd(v.study)
 
%% ===============================================
%% [1]  import Bruker data
%% ===============================================
cprintf('*[0 .5 0]',['IMPORT BRUKER DATA '  '\n']);
% DISPLAY all Bruker-files from 'raw'-folder, PLEASE INSPECT THE TABLE BEFORE DOING THE NEXT STEP
w1=xbruker2nifti(v.paraw,0,[],[],'gui',0,'show',1);
% ===============================================
%FILTER ONLY THE TURBORARE
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol','TurboRARE'});
%% rename turborare as 't2.nii' but write only if file did not exist before
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0,'outname','t2.nii','overwrite',0);
antcb('update'); %update GUI
 
%% ========================================================================
%% [2] select images that hane not yet registered to standard space
%% =========================================================================
counts=antcb('countfiles', 'x_t2.nii');
ix_mdir2regster=find(counts==0);
antcb('selectdirs',ix_mdir2regster);
 
%% ========================================================================================================================
%% [3.] calculate transformation & back-transformation (native-space (NS) -- standard-space (SS))
%%      using parallel-processing
%% =======================================================================================================================
xwarp3('batch','task',[1:4],'autoreg',1,'parfor',1);





%% #################################################
% pipeline
% from Bruker-import to standardspace

%% ==============================================
%% 1.  make ANTx-project
%%     CREATE A PROJECT-FILE WITHOUT GUI: HERE THE PROJECTFILE "proj2.m" IS CREATED USING A VOXELSIZE
%%     OF [.07 .07 .07] mm, and the ANIMAL-TEMPLATE "mouse_Allen2017HikishimaLR" is used, with species 'mouse'
% ===============================================
makeproject('projectname',fullfile(pwd,'proj.m'), 'voxsize',[.07 .07 .07],...
    'wa_refpath','D:\MATLAB\anttemplates\mouse_Allen2017HikishimaLR',...
    'wa_species','mouse')

antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

%% ==============================================
%%   2. IMPORT BRUKER-DATA (use all steps here)
%% ===============================================
% DISPLAY all Bruker-files from 'raw'-folder, PLEASE INSPECT THE TABLE BEFORE DOING THE NEXT STEP
w1=xbruker2nifti(fullfile(pwd,'raw'),0,[],[],'gui',0,'show',1);
 
% FILTER and DISPLAY a list of Bruker files where the protocol name contains 'T2_ax_mousebrain'
protocol='T2_ax_mousebrain'
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol',protocol});
 
% IMPORT Bruker files where the protocol name contains 'T2_ax_mousebrain'
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',0,'flt',{'protocol',protocol},...
    'paout',fullfile(pwd,'dat'),'ExpNo_File',1);


%% ========================================================================================
%%   3. copy and rename structural image as "t2.nii"
%%      "t2.nii" will be used for transformation to standard space
%% =========================================================================================
antcb('selectdirs','all');   % select all animal-folders
xrename(0,'2_1_T2_ax_mousebrain_3.nii','t2.nii',':');% copy file and name it 't2.nii'

%% ========================================================================================
%%   4. get HTML-file with pre-orientations 
%%      please inspect the HTML-file. Use the best-matching rotation index from the HTML file 
%%      to update the orientType variable in the project file (proj.m).
%% ========================================================================================
antcb('getpreorientation','selectdirs',1);% GET HTMLFILE WITH PRE-ORIENTATION FOR TRAFO TO STANDARD-SPACE from 1st animal

%% ========================================================================================
%%   5. change 'orientType' variable in project-file
%%      When inspecting the HTML-file best orientation is [1] which is set in 'orientType' variable 
%%      in project-file, projectfile is saved and reloaded
%% ========================================================================================
global an
an.wa.orientType=1   ;% set orientType to [1]
antcb('saveproject') ;% save projfile
antcb('reload')      ;% reload projfile
clear an

%% ========================================================================================================================
%%   6. calculate transformation & back-transformation (native-space (NS) -- standard-space (SS))
%%      using parallel-processing
%% =======================================================================================================================
antcb('selectdirs','all');   % select all animal-folders
xwarp3('batch','task',[1:4],'autoreg',1,'parfor',1);

 
%% ================================================================
%%  7. transform images from native to standard-space (SS)
%% =================================================================
 
antcb('selectdirs','all'); %select all animals
% transform bias-corrected t2.nii ('mt2.nii') to SS using B-spline interpolation
doelastix(1, [], 'mt2.nii'  ,3 ,'local' );
 
% transform GrayMatter and WhiteMatter Imaget to SS using linear interpolation
doelastix(1, [], {'c1t2.nii' 'c2t2.nii'}  ,1 ,'local' ); 
 
%% ================================================================
%%  8. transform images from standard-space to native-space  (NS)
%% =================================================================
% transform brain-hemisphere mask from standard-space to native-space using NN-interpolation
doelastix(-1, [], {'AVGThemi.nii'}  ,0 ,'local' );
 
%% ====================================================================================
%%  9. region-based image readout from image in standard-space
%%     get region-based paramers of GrayMatter-image in SS using AllenBrain atlas
%% =====================================================================================
z=[];                                                                                                                                                                              
z.files        = { 'x_c1t2.nii' };            % % files used for calculation                                                                                                                
z.fileNameOut  = 'paras_grayMatter_SS';       % % <optional> specific name of the output-file. EMPTY FIELD: use timestamp+paramter for file name                                            
xgetlabels4(0,z);  
 
%% ====================================================================================
%%  10. region-based image readout from image in native-space (NS)
%%      get region-based paramers of GrayMatter-image in NS using AllenBrain atlas
%% =====================================================================================
z=[];
z.files        = {'c1t2.nii'};  % files used for calculation     
z.space        =  'native'  ;% use images from "standard","native" or "other" space 
z.hemisphere   =  'both';   % hemisphere used: "left","right","both" (united)  or "seperate" (left and right separated)
z.fileNameOut  = 'paras_grayMatter_NS';            % % <optional> specific name of the output-file. EMPTY FIELD: use timestamp+paramter for file name                                            
xgetlabels4(0,z);
 
 
 
%% #################################################
% pipeline
% QSM-pipeline
 
cf;clear;
addpath('D:\MATLAB\qsm_tools'); %add path of QSM-wrapper functions
 
%% ===============================================
%% parameter
%% ===============================================
v=struct();
v.pastudy      ='H:\Daten-2\Imaging\AG_Boehm_Sturm\ERC_Syn_2025\GEMI_pilot_2025\qsm_ana'; %path of study
v.paraw        =fullfile(v.pastudy,'raw'); % path: Bruker-rawdata
v.protocol     ='MPM_3D_0p15'    ;         % substring contained in 'protocoll' in Bruker-rawdata to use for QSM
v.qsmfilefilter={'pd'  'mt' 't1'};         % QSM: use these filter to select the input QSM-images
v.qsmnewname   ={'PD'  'MT' 'T1'};         % QSM: new namestring as part of the new files)
%                                          %   note that length and order of "qsmfilefilter" and "qsmnewname" must match
v.useqsmfilefilter=1       ;% if [1]: the string in qsmfilefilter is used for 
%                           % selecting the coorect file
%                           %if [0]: files are selected based on the listorder of 
%                           % the files, accordingly the order of the strings in "qsmfilefilter" 
%                           % must match order of file-listing (REASON: in one study somebody forgot
%                           % to change the protocollnames for 'pd'  'mt' 't1' ...all names were identicall)
v.template_refpath   ='D:\MATLAB\anttemplates\mouse_Allen2017HikishimaLR'; %path of used animal-template
v.template_specis   ='mouse';               % species
v.template_voxsize  =[.07 .07 .07];         % target resolution in standardspace (ideally same as in template)
 
v.SEPIApath    ='D:\MATLAB\sepia-1.2.2.6'; % path of sepia toolbox
v.TE2keep      =[2:8];                     % TE's tto keep (1st one might bee noisy)
% ===============================================
cprintf('*[0 .5 0]',['PARAMETER' '\n']);
disp(v);
 
%% ==============================================
%%  [0] make project  
%% ===============================================
makeproject('projectname',fullfile(v.pastudy,'proj.m'), 'voxsize',v.template_voxsize,...
    'wa_refpath',v.template_refpath,...
    'wa_species',v.template_specis)
antcb('load',fullfile(v.pastudy,'proj.m')); % LOAD A PROJECT-FILE "proj.m"
 
%% ==============================================
%%  [1] IMPORT BRUKER-DATA (use all steps here)
%% ===============================================
% DISPLAY all Bruker-files from 'raw'-folder, PLEASE INSPECT THE TABLE BEFORE DOING THE NEXT STEP
w1=xbruker2nifti(v.paraw,0,[],[],'gui',0,'show',1);
 
% FILTER and DISPLAY a list of Bruker files where the protocol name contains 'T2_ax_mousebrain'
% % % protocol='MPM_3D_0p15'
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol',v.protocol});
 
% IMPORT Bruker files where the protocol name contains 'T2_ax_mousebrain'
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',0,'flt',{'protocol',v.protocol},...
    'paout',fullfile(v.pastudy,'dat'),'ExpNo_File',1,'PrcNo_File',1);
 
%% check if filenumber is consistent
antcb('selectdirs','all');
numfiles=antcb('countfiles', v.protocol);
pat=(numfiles)/(length(v.qsmfilefilter)*2);
numfiles_str=strjoin(cellfun(@(a){[ num2str(a) ]} , num2cell(numfiles)),',');
disp(['number of QSM-files found: ' numfiles_str])
if length(unique(pat))~=1
   error('some animals have different numbers of QSM-files..check') ;
end
if unique(pat)~=round(unique(pat))
   error('some files are missing..presumably the phase-image') ; 
end
 
% ==============================================
%% [2]  work on some of the animals
% ===============================================
animal_dropped=[];  % exclude animal (by number) here
animal_ok     =setdiff([1:length(antcb('getallsubjects'))],  animal_dropped);
% animal_ok   =[4  7 8]
% antcb('selectdirs',[1:3 5 6 9 10 ])
antcb('selectdirs',animal_ok);
mdirs=antcb('getsubjects');

%% ==============================================
%%   [3a] rename files 
%% ===============================================
newnames={...
    'qsm_PD_mag.nii'
    'qsm_PD_pha.nii'
    'qsm_T1_mag.nii'
    'qsm_T1_pha.nii'
    'qsm_MT_mag.nii'
    'qsm_MT_pha.nii'
    };
for i=1:length(mdirs)
    fi=spm_select('List',mdirs{i},[v.protocol]);
    fi=cellstr(fi);
    [~,animal]=fileparts(mdirs{i});
    cprintf('*[0 .5 0]',['renaming files: [' pnum(i,3) '] '  animal '\n']);
    if v.useqsmfilefilter==0
        if length(fi)==6
            F1=stradd(fi       , [mdirs{i} filesep],1);
            F2=stradd(newnames , [mdirs{i} filesep],1);
            copyfilem(F1,F2);
            showinfo2(['copied files'],mdirs{i});
        end
    elseif v.useqsmfilefilter==1
        for j=1:length(v.qsmfilefilter)
            fi2=fi(regexpi2(fi,v.qsmfilefilter{j}));
            imgNum=1;  %magnitude-image
            F1=fullfile(mdirs{i}, fi2{imgNum}                          ); %MAG-image-in
            F2=fullfile(mdirs{i}, [ 'qsm_' v.qsmnewname{j} '_mag.nii'  ]); %MAG-image-out
            imgNum=2;  %phase-image
            F3=fullfile(mdirs{i}, fi2{imgNum}                         ); %MAG-image-in
            F4=fullfile(mdirs{i}, [ 'qsm_' v.qsmnewname{j} '_pha.nii'  ]); %MAG-image-out
            copyfile(F1,F2,'f');
            copyfile(F3,F4,'f'); 
        end
    end
end
%% ==============================================
%%   [3b] replace the header of the 
%%      phasemaps with the magnitude-header
%% ===============================================
  cprintf('*[0 .5 0]',['replace phase-HDR' '\n']);
for i=1:length(v.qsmnewname)
    z=[];
    z.files =  {...
        ['qsm_' v.qsmnewname{i} '_pha.nii']     ['qsm_' v.qsmnewname{i} '_pha.nii']     'rHDR:'
        ['qsm_' v.qsmnewname{i} '_mag.nii']     ''                  'ref'  };
   xrename(0,z.files(:,1),z.files(:,2),z.files(:,3));
    %disp(z.files);
    
end
 
%% ==============================================
%%   [4] extract first magnitude-vol and use as t2.nii for registration
%% ===============================================
% % % % % antcb('selectdirs','all');
xrename(0,'qsm_PD_mag.nii','t2.nii','1');
 
%% ========================================================================================
%%  [5] get HTML-file with pre-orientations 
%%      please inspect the HTML-file. Use the best-matching rotation index from the HTML file 
%%      to update the orientType variable in the project file (proj.m).
%%      This step has to be done only for one animal per study, assumed that oriention is identical for all animals
%% ========================================================================================
antcb('getpreorientation','selectdirs',1);% GET HTMLFILE WITH PRE-ORIENTATION FOR TRAFO TO STANDARD-SPACE from 1st animal
 
%% ========================================================================================
%%  [6] change 'orientType' variable in project-file
%%      When inspecting the HTML-file best orientation is [12] which is set in 'orientType' variable 
%%      in project-file, projectfile is saved and reloaded
%% ========================================================================================
global an
an.wa.orientType=11        ;% set preorientation: [12]: florian [11] berlin
an.wa.usePriorskullstrip=7 ;% skullstripping method
antcb('saveproject')       ;% save projfile
antcb('reload')            ;% reload projfile
clear an
 
%% ========================================================================================================================
%%  [7] calculate transformation & back-transformation (native-space (NS) -- standard-space (SS))
%%      using parallel-processing
%% =======================================================================================================================
% antcb('selectdirs','all');   % select all animal-folders
antcb('selectdirs',animal_ok);
xwarp3('batch','task',[1:4],'autoreg',1,'parfor',1);
 
%% ================================================================
%%  [8] transform mask-image from standard-space to native-space  (NS)
%% =================================================================
% transform brain mask from standard-space to native-space using NN-interpolation
doelastix(-1, [], {'AVGTmask.nii'}  ,0 ,'local' );
 
%% ==============================================
%%  [9] make QSM header
%% ===============================================
antcb('selectdirs',animal_ok);
mdirs  =antcb('getsubjects');
for j=1:length(mdirs)
    pam   =mdirs{j};
    [~,animal]=fileparts(pam);
    cprintf('*[0 .5 0]',['make header: [' pnum(i,3) '] '  animal '\n']);
    flt='^qsm_.*_mag.nii'; %only magnitudue
    fis= spm_select('FPList',pam,flt); fis=cellstr(fis);
    for i=1:length(fis)
        nifti     =fis{i};
        fo1=qsm_makeheader_v3(nifti,v.paraw,2 );
    end
end
 
%% ==============================================
%% [10]  run QSM
%% ===============================================
antcb('selectdirs',animal_ok);
mdirs=antcb('getsubjects');
 
s.SEPIApath=v.SEPIApath;%'D:\MATLAB\sepia-1.2.2.6';
s.TE2keep  =v.TE2keep;%[2:8];
for j=1:length(mdirs)
    pam   =mdirs{j};
    [~,animal]=fileparts(pam);
    cprintf('*[0 .5 0]',['running QSM: [' pnum(j,3) '] '  animal '\n']);
    flt='^qsm_.*_header.*.mat';
    hdrfiles= spm_select('List',pam,flt); hdrfiles=cellstr(hdrfiles);
    for i=1:length(v.qsmnewname)
        ix=regexpi2(hdrfiles,v.qsmnewname{i});
        hdrfile=fullfile(   pam,  hdrfiles{ix} );
        if exist(hdrfile)==2
            s.HDRfile=hdrfile;
            fo1=qsm_run_approach1(s);
        else
            disp(['..not found: ' hdrfile ])  ;
        end
    end
end
 
%% ==============================================
%%  [11] make PNG of chi-image
%% ===============================================
mdirs=antcb('getsubjects');
for j=1:length(mdirs)
    pam   =mdirs{j};
    fis= spm_select('FPList',pam,'^chimap_.*.nii'); fis=cellstr(fis);
    for i=1:length(fis)
        fo1=make_chipng(fis{i} );
    end
end
 
%% ==============================================
%% [12] make ppt
%% ===============================================
mdirs=antcb('getsubjects');
paout =v.pastudy;
pptfile =fullfile(paout,'chimaps.pptx');
for j=1:length(mdirs)
    pam   =mdirs{j};
    [~,animal]=fileparts(pam);
    titlem  =['chimaps: ' animal ];
    [pngs]   = spm_select('FPList',pam,'^chimap_.*.png');    pngs=cellstr(pngs);
    tx=[ ['ANIMAL: '  pam ]; pngs];
    if j==1; doc='new'; else; doc='add'; end
    img2ppt(paout,pngs, pptfile,'size','A4l','doc',doc,...
        'crop',0,'gap',[0 0 ],'columns',1,'xy',[0 1 ],'wh',[ 25 5.9],...
        'title',titlem,'Tha','center','Tfs',20,'Tcol',[0 0 0],'Tbgcol',[0.3 0.74 0.93],...
        'text',tx,'tfs',8,'txy',[0 19],'tbgcol',[1 1 1],'disp',0);  
end
showinfo2(['pptfile'],pptfile);
 

%% #################################################
% pipeline
% MPM-pipeline-invivo
%% use an independent project for MPM, because native space is T1/PD/MT-space
%% i.e. turborare is registered to T1/PD/MT
%% ===================================================================
 
%%  ######################################################################
%%  [PART-1] ANTx-setup, BRUKER IMPORT, CONFIGURATIONS
%%  ######################################################################


%% ===============================================
%% [1]  set parameter
%% ===============================================
 
try; antcb('close'); end
clear all
cf;clear, clc, warning off;
 
v.study      ='H:\Daten-2\Imaging\AG_Penack_ICANS\MPM_analysis'; %study-folder
v.paraw      ='H:\Daten-2\Imaging\AG_Penack_ICANS\raw' ; %Bruker-rawdata-folder
v.mpm        ='D:\MATLAB\mpm_rodent'                ;%PATH of: wrapper functions
v.MPMtoolbox ='D:\MATLAB\hMRI-toolbox-0.2.4'        ;%%PATH of: MPM-toolbox
 
% ===============================================
cd(v.study);
if exist(fullfile(v.study,'dat'))==7    %remove dat-folder if exist
    rmdir(fullfile(v.study,'dat'),'s');
end
%remove mpm-folder if exist
if exist(fullfile(v.study,'mpm'))==7    %remove mpm-folder if exis
    rmdir(fullfile(v.study,'mpm'),'s');
end
if exist(fullfile(v.study,'templates'))==7  %remove templates-folder if exist
    rmdir(fullfile(v.study,'templates'),'s');
end
 
%% ===============================================
%% [2]  make ANTx-project
%% ===============================================
cprintf('*[0 .5 0]',['MAKE ANTX-PROJECT '  '\n']);
makeproject('projectname',fullfile(v.study,'proj.m'), 'voxsize',[.07 .07 .07],...
    'wa_refpath','D:\MATLAB\anttemplates\mouse_Allen2017HikishimaLR',...
    'wa_species','mouse')
antcb('load',fullfile(v.study,'proj.m')); % LOAD A PROJECT-FILE "proj.m"
 
antcb('copytemplates'); %copy templates to study

%% ===============================================
%% [3]  import Bruker data
%% ===============================================
cprintf('*[0 .5 0]',['IMPORT BRUKER DATA '  '\n']);
% DISPLAY all Bruker-files from 'raw'-folder, PLEASE INSPECT THE TABLE BEFORE DOING THE NEXT STEP
w1=xbruker2nifti(v.paraw,0,[],[],'gui',0,'show',1);
% ===============================================
% FILTER and DISPLAY a list of Bruker files for MPM-files
protocol='MPM_3D';
%THIS MIGHT CONTAIN MAGNITUDE AND PHASE VOLUMES
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',...
    {'protocol',protocol});
%USE ONLY THE MAGNITUDE VOLUME BY USING ONLY THE PrcNo OF [1]
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',...
    {'protocol',protocol,'PrcNo','1'});
% ===============================================
% IMPORT Bruker files where the protocol name contains MPM-data
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0,'flt',{'protocol',protocol},...
    'paout',fullfile(v.study,'dat'),'ExpNo_File',1);
%IMPORT TURBORARE
w4=xbruker2nifti(w1,0,[],[],'gui',0,'show',0,'flt',{'protocol','TurboRARE'},...
    'paout',fullfile(v.study,'dat'),'ExpNo_File',1);
dispfiles;% check files
 
%% ==============================================
%%  [4] rename files
%% ===============================================
cprintf('*[0 .5 0]',['RENAME FILES '  '\n']);
antcb('selectdirs','all');
xrename(0,['.*' protocol '.*pd' '.*'],'in_PD.nii','copy');
xrename(0,['.*' protocol '.*t1' '.*'],'in_T1.nii','copy');
xrename(0,['.*' protocol '.*mt' '.*'],'in_MT.nii','copy');
xrename(0,['.*' 'TurboRARE'     '.*'],'in_t2.nii','copy'); 
dispfiles;% check files
 
%% =========================================================================================================================
%%  [5] change ANTx-config: 
%% no skullstripped brains, thus use default 'usePriorskullstrip'-method
%% ==========================================================================================================================
% cprintf('*[0 .5 0]',['SET  TYPE OF SKULLSTRIPPING'  '\n']);
% antcb('set','wa.usePriorskullstrip',6);
% drawnow;
 


%%  ######################################################################
%%     [PART-2] MPM-ANALYSIS
%%  ######################################################################

%% =========================================================================================================================
%% [6] set path of MPM-wrapper functions  (or use hyperlink from cmd-window)
%% ==========================================================================================================================
cprintf('*[0 .5 0]',['ADD MPM-PATH'  '\n']);
cd(v.mpm)  ; %go to mpm-wrapper functions
mpmlink    ; %add path path of mpm-wrapper-functions
cd(v.study); %go back to study-path
 
%% ==============================================
%% [7] MPM-setup
%% ==============================================
cprintf('*[0 .5 0]',['MPM-SETUP'  '\n']);
f_setup('ini','mpm.MPM_path',v.MPMtoolbox); % initialize MPM for this study
 
my_MPMpath=fullfile(v.study,'mpm'); %folder with MPM-configuration for this study
config    =fullfile(my_MPMpath, 'mpm_config'); %this file is created and is modifed in below steps
excelfile =fullfile(my_MPMpath,'mpm_NIFTIparameters.xlsx');%this file is created and is modifed in below steps
 
%% ==============================================
%%  [8] check files (not needed now)
%% ===============================================
% edit(config)
cprintf('*[0 .5 0]',['CHECK FILES..MANUALLY CHANGE SETTINGS IF NEEDED'  '\n']);
disp(['<a href="matlab: edit(''' config ''');">' 'edit mpm_config-file'...
    '</a>' ' * please check the configfile* ']);
showinfo2(['excelfile-riginal'],excelfile);
 
%% ==========================================================
%% [9] write MPM-file names in the excelfile (2nd column)
%% ===========================================================
cprintf('*[0 .5 0]',['WRITE NAMES OF MPM-FILES IN EXCELFILE'  '\n']);
[~,~,a0]=xlsread(excelfile,1);
ha=a0(1,:);
a =a0(2:end,:);
a(:,2)={nan};
a{strcmp(a(:,1),'t2w'),2}='in_t2.nii';
a{strcmp(a(:,1),'PD' ),2}='in_PD.nii';
a{strcmp(a(:,1),'MT' ),2}='in_MT.nii';
a{strcmp(a(:,1),'T1' ),2}='in_T1.nii';
pwrite2excel(excelfile,{1 'blanko-1'}, ha,[],a);
showinfo2(['excelfile-modified'],excelfile);
 
%% ========================================================================
%% [10] get orientation from 'in_t2.nii'-space to 'T1/MT/PD'-space
%% please check HTML-file for best preorientation ..than go to next step
%% ========================================================================
f_getconfig(config); % load MPM-config of this study
f_estimPreorientHTML()
%PLEASE CHECK THE HTML-FILE before running the next step (f_setup)!
% --> here the best preorientation is: rotTable-Index [2]: which is '0 0 0'
%--> thus, in the next step we'll set 'mpm.t2w_preorient' to [0 0 0]
 
%% ================================================================
%% [11] set preorientation from 'in_t2.nii'-space to 'AVGT.nii'-space
%% via f_setup('update',...
%% ================================================================
f_setup('update','mpm.MPM_path',v.MPMtoolbox, 'mpm.t2w_preorient',[0 0 0]); 

showinfo2(['excelfile-modified'],excelfile);
disp(['<a href="matlab: edit(''' config ''');">' 'edit mpm_config-file'...
    '</a>' ' * please check the configfile* ']);
 
%% ============================================================================
%% [12] set preorientation from  'T1/MT/PD'-space to  'AVGT.nii'-space
%% please check HTML-file for best preorientation ..than go to next step
%% ============================================================================
antcb('copytemplates'); %get template
antcb('selectdirs','all');
mdirs= antcb('getsubjects');
F1=fullfile(mdirs{1}, 'in_T1.nii');           %use 'T1' from 1st animal
F2=fullfile(v.study,'templates','AVGT.nii');  %use 'AVGT.nii' from template-path
z=[];
z.source       =F1;%source image ('T1/MT/PD'-space)
z.target       =F2;%reference image ('AVGT.nii'-space)
z.outputstring ='sameOrient'; % % prefix of HTML-fileName
xgetpreorientationHTML(0,z);
 
%% ==========================================================================
%% [13] set preorientation from 'T1/MT/PD'-space to 'AVGT.nii'-space
%% best preorientation is rotTable-Index [1]:
%% ==========================================================================
antcb('set','wa.orientType',1);
 
%% ==============================================
%% [14]  RUN MPM-analysis
%%     to see steps, type:  mpm('steps')
%% ===============================================
clear global mpm
cprintf('*[0 .5 0]',['RUN MPM'  '\n']);
loadconfig(fullfile(v.study,'proj.m')); %load ANTX-project of current study
 
w=struct();
w.mpm_configfile   = fullfile(v.study,'mpm','mpm_config.m' );  % mpm-configfile
w.antx_configfile  = fullfile(v.study,'proj.m' );              % antx-projectfile(configfile)
w.pstep            = 'all' ;%preprocessing steps,'all' or use indices([1:5]; see mpm('steps')
w.hstep            = 'all' ;%hmri-processing steps,'all' or use indices([1:5]; see mpm('steps');
w.mdirs=antcb('getallsubjects')  ; % path of animals-DIRs to process
mpm('nogui',w)             ; % run proccessing steps without GUI
 
%% ==============================================
%% [15] QA 
%% ==============================================
% please check:
% [1] QA_REG_contourPD_normalized--AVGT.html: this HTML-file contains the registration of "PD_normalized.nii"
%  onto AVGT.nii for all aninmals(also check the respective values)
% [2] if something is odd in [1], check "summary.html" in the study-folder







%% #################################################
% pipeline
% MPM-pipeline_exvivo (skullstripped)
%% turborare-image is used  and registered to MD/T1/PD space,
%% --->advantage: better biascorrection compared to scenario where
%% 1st volume of T1(or MT/PD) is used as 't2.nii'
%% ===================================================================
 


%% ===============================================
%% [1]  set parameter
%% ===============================================
 
try; antcb('close'); end  %close ANTx-gui
clear all; cf; clc; warning off;
 
v.study      ='H:\Daten-2\Imaging\Paul\mpm_stuff\mpm_oxford_exvivo'     ; %study-folder
v.paraw      ='H:\Daten-2\Imaging\AG_Infante_Duarte\Jiliang\Oxford\raw' ; %Bruker-rawdata-folder
v.mpm        ='D:\MATLAB\mpm\mpm_rodent'                                ; %PATH of: wrapper functions
v.MPMtoolbox ='D:\MATLAB\hMRI-toolbox-0.2.4'                            ;%%PATH of: MPM-toolbox
cd(v.study); %go study study-folder 
% ===============================================
%remove dat-folder if exist
if exist(fullfile(v.study,'dat'))      ==7;  rmdir(fullfile(v.study,'dat'),'s');      end  
%remove mpm-folder if exist
if exist(fullfile(v.study,'mpm'))      ==7;  rmdir(fullfile(v.study,'mpm'),'s');       end
  %remove templates-folder if exist
if exist(fullfile(v.study,'templates'))==7;  rmdir(fullfile(v.study,'templates'),'s'); end

%% ===============================================
%% [2]  make ANTx-project
%% ===============================================
cprintf('*[0 .5 0]',['MAKE ANTX-PROJECT '  '\n']);
makeproject('projectname',fullfile(v.study,'proj.m'), 'voxsize',[.07 .07 .07],...
    'wa_refpath','D:\MATLAB\anttemplates\mouse_Allen2017HikishimaLR',...
    'wa_species','mouse'); %make new ANTx-project: use mouse-mouse_Allen2017HikishimaLR-template
antcb('load',fullfile(v.study,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

antcb('copytemplates'); %copy templates to study

%  
%% ===============================================
%% [3]  import Bruker data
%% ===============================================
cprintf('*[0 .5 0]',['IMPORT BRUKER DATA '  '\n']);
% DISPLAY all Bruker-files from 'raw'-folder, PLEASE INSPECT THE TABLE BEFORE DOING THE NEXT STEP
w1=xbruker2nifti(v.paraw,0,[],[],'gui',0,'show',1);
% === [ DISPLAY ONLY ] ====================================
% FILTER and DISPLAY a list of Bruker files for MPM-files
protocol='MPM_3D';
%THIS MIGHT CONTAIN MAGNITUDE AND PHASE VOLUMES
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',...
    {'protocol',protocol});
%USE ONLY THE MAGNITUDE VOLUME BY USING ONLY THE PrcNo OF [1]
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',...
    {'protocol',protocol,'PrcNo','1'});
% =====[ IMPORT DATA ]==========================================
% IMPORT Bruker files where the protocol name contains MPM-data
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0,'flt',{'protocol',protocol},...
    'paout',fullfile(v.study,'dat'),'ExpNo_File',1);
%IMPORT TURBORARE
w4=xbruker2nifti(w1,0,[],[],'gui',0,'show',0,'flt',{'protocol','TurboRARE'},...
    'paout',fullfile(v.study,'dat'),'ExpNo_File',1);
dispfiles;% check files
 
%% ==============================================
%%  [4] rename files
%% ===============================================
cprintf('*[0 .5 0]',['RENAME FILES '  '\n']);
antcb('selectdirs','all');
xrename(0,['.*' protocol '.*pd' '.*'],'in_PD.nii','copy');
xrename(0,['.*' protocol '.*t1' '.*'],'in_T1.nii','copy');
xrename(0,['.*' protocol '.*mt' '.*'],'in_MT.nii','copy');
xrename(0,['.*' 'TurboRARE'  '.*'   ],'in_t2.nii','copy'); % IMPORTANT do not name turborare as 't2.nii', because pre-rotation will be changed later
dispfiles;% check files
 
%% =========================================================================================================================
%%  [5] change ANTx-config: 
%%  Because brains are skullstripped and stored in PBS --> we use another segmentation-type(10)
%%  also change fastsegment-flag to [0]  --> might be an issue with later MPM-biascorrecton
%% ==========================================================================================================================
cprintf('*[0 .5 0]',['SET  TYPE OF SKULLSTRIPPING'  '\n']);
antcb('set','wa.usePriorskullstrip',10); %set skullstripping-type to [10]
antcb('set','wa.fastSegment'       ,0); % set fast segmentation to [0]
drawnow;
 

%% =========================================================================================================================
%% [6] set path of MPM-wrapper functions  (or use hyperlink from cmd-window)
%% ==========================================================================================================================
cprintf('*[0 .5 0]',['ADD MPM-PATH'  '\n']);
cd(v.mpm)  ; %go to mpm-wrapper functions
mpmlink    ; %add path path of mpm-wrapper-functions
cd(v.study); %go back to study-path
 
%% ==============================================
%% [7] MPM-setup
%% ==============================================
cprintf('*[0 .5 0]',['MPM-SETUP'  '\n']);
f_setup('ini','mpm.MPM_path',v.MPMtoolbox); % initialize MPM for this study
 
my_MPMpath=fullfile(v.study,'mpm');            %folder with MPM-configuration for this study
config    =fullfile(my_MPMpath, 'mpm_config'); %this file is created and is modifed in below steps
excelfile =fullfile(my_MPMpath,'mpm_NIFTIparameters.xlsx');%this file is created and is modifed in below steps
 
%% ==============================================
%%  [8] check files (not needed now)
%% ===============================================
% edit(config)
cprintf('*[0 .5 0]',['CHECK FILES..MANUALLY CHANGE SETTINGS IF NEEDED'  '\n']);
disp(['<a href="matlab: edit(''' config ''');">' 'edit mpm_config-file'...
    '</a>' ' * please check the configfile* ']);
showinfo2(['excelfile-riginal'],excelfile);
 
%% ==========================================================
%% [9] write MPM-file names in the excelfile (2nd column)
%% ===========================================================
cprintf('*[0 .5 0]',['WRITE NAMES OF MPM-FILES IN EXCELFILE'  '\n']);
[~,~,a0]=xlsread(excelfile,1);
ha=a0(1,:);
a =a0(2:end,:);
a(:,2)={nan};
a{strcmp(a(:,1),'t2w'),2}='in_t2.nii';
a{strcmp(a(:,1),'PD' ),2}='in_PD.nii';
a{strcmp(a(:,1),'MT' ),2}='in_MT.nii';
a{strcmp(a(:,1),'T1' ),2}='in_T1.nii';
pwrite2excel(excelfile,{1 'blanko-1'}, ha,[],a);
showinfo2(['excelfile-modified'],excelfile);
 
%% ========================================================================
%% [10] get PRE-ORIENTATION from 't2.nii'-space to 'T1/MT/PD'-space
%% please check HTML-file for best PRE-ORIENTATION ..than go to next step
%% ========================================================================
f_getconfig(config); % load MPM-config of this study
f_estimPreorientHTML()
%PLEASE CHECK THE HTML-FILE before running the next step (f_setup)!
% --> here the best preorientation is: rotTable-Index [14]: which is '1.5708 0 1.5708'
%-->  in the next step we'll set 'mpm.t2w_preorient' to [1.5708 0 1.5708]
 
%% ================================================================
%% [11] set PRE-ORIENTATION from 't2.nii'-space to 'AVGT.nii'-space
%% via f_setup('update',...
%% ================================================================
f_setup('update','mpm.MPM_path',v.MPMtoolbox, 'mpm.t2w_preorient',[1.5708 0 1.5708]);
 
showinfo2(['excelfile-modified'],excelfile);
disp(['<a href="matlab: edit(''' config ''');">' 'edit mpm_config-file'...
    '</a>' ' * please check the configfile* ']);
 
%% ============================================================================
%% [12] set PRE-ORIENTATION from  'T1/MT/PD'-space to  'AVGT.nii'-space (template space)
%% please check HTML-file for best PRE-ORIENTATION ..than go to next step
%% ============================================================================
antcb('selectdirs','all');
mdirs= antcb('getsubjects');
F1=fullfile(mdirs{1}, 'in_T1.nii');           %use 'T1' from 1st animal
F2=fullfile(v.study,'templates','AVGT.nii');  %use 'AVGT.nii' from template-path
z=[];
z.source       =F1;%source image ('T1/MT/PD'-space)
z.target       =F2;%reference image ('AVGT.nii'-space)
z.outputstring ='sameOrient'; % % prefix of HTML-fileName
xgetpreorientationHTML(0,z);
 
%% ==========================================================================
%% [13] set PRE-ORIENTATION from 'T1/MT/PD'-space to 'AVGT.nii'-space
%% best PRE-ORIENTATION is rotTable-Index [11]: which is '3.1416 0 1.5708'
%% ==========================================================================
antcb('set','wa.orientType',11);
 
%% ==============================================
%% [14]  RUN MPM-analysis
%%     to see steps, type:  mpm('steps')
%% ===============================================
clear global mpm
cprintf('*[0 .5 0]',['RUN MPM'  '\n']);
loadconfig(fullfile(v.study,'proj.m')); %load ANTX-project of current study
 
w=struct();
w.mpm_configfile   = fullfile(v.study,'mpm','mpm_config.m' );  % mpm-configfile
w.antx_configfile  = fullfile(v.study,'proj.m' );              % antx-projectfile(configfile)
w.pstep            = 'all' ;%preprocessing steps,'all' or use indices([1:5]; see mpm('steps')
w.hstep            = 'all' ;%hmri-processing steps,'all' or use indices([1:7]; see mpm('steps');
w.mdirs=antcb('getallsubjects')  ; % path of animals-DIRs to process
mpm('nogui',w)             ; % run proccessing steps without GUI
 

if 0
    %% ==============================================
    %% server/matlab-down after weekend
    %% [15]  RUN all "hsteps"-again 
    %%     to see steps, type:  mpm('steps')
    %% ===============================================
    clear global mpm
    cprintf('*[0 .5 0]',['RUN MPM'  '\n']);
    loadconfig(fullfile(v.study,'proj.m')); %load ANTX-project of current study
    
    w=struct();
    w.mpm_configfile   = fullfile(v.study,'mpm','mpm_config.m' );  % mpm-configfile
    w.antx_configfile  = fullfile(v.study,'proj.m' );              % antx-projectfile(configfile)
    w.pstep            = [] ;%preprocessing steps,'all' or use indices([1:5]; see mpm('steps')
    w.hstep            = 'all' ;%hmri-processing steps,'all' or use indices([1:7]; see mpm('steps');
    w.mdirs=antcb('getallsubjects')  ; % path of animals-DIRs to process
    mpm('nogui',w)             ; % run proccessing steps without GUI
    
end

% ==============================================
%% [15] QA 
% please check:
% [1] QA_REG_contourPD_normalized--AVGT.html: this HTML-file contains the registration of "PD_normalized.nii"
%  onto AVGT.nii for all aninmals(also check the respective values)
% [2] if something is odd in [1], check "summary.html" in the study-folder
% ===============================================

















 
%% #################################################
% pipeline
% T1_FLASH-pipeline (realign/register series of T1_FLASH volumes)

%% make ANTx-project
%% import Brukerdata
%% flash (optional) : simulate movement/translation over time
%% flash: make 4D 
%% flash: realign vols
%% copy&rename  RARE to 't2.nii'
%% flash: coregister flash to t2.nii
%% (optional):  get HTML-file with pre-orientations
%% (optional): change 'orientType' variable in project-file
%% calculate transformation & back-transformation (native-space (NS) -- standard-space (SS))
%% transform flash to standard-space (SS)
%% make HTML with overlay

%% ******************************************************************
%%  PART-1  : define project and template
%% ******************************************************************
%% ==============================================
%%     make ANTx-project
%%     CREATE A PROJECT-FILE WITHOUT GUI: HERE THE PROJECTFILE "proj.m" IS CREATED 
%%     USING A VOXELSIZE OF [.09 .09 .09] mm, and the ANIMAL-TEMPLATE "rat_SIGMA_RAT" 
%%     is used, with species 'rat'
% ===============================================
makeproject('projectname',fullfile(pwd,'proj.m'), 'voxsize',[0.09 0.09 0.09],...
    'wa_refpath','F:\anttemplates\rat_SIGMA_RAT',...
    'wa_species','rat')
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

%% ==============================================
%%    IMPORT BRUKER-DATA (use all steps here)
%% ===============================================
% DISPLAY all Bruker-files from 'raw'-folder, PLEASE INSPECT THE TABLE BEFORE DOING THE NEXT STEP
w1=xbruker2nifti(fullfile(pwd,'raw'),0,[],[],'gui',0,'show',1);

% FILTER and DISPLAY a list of Bruker files 
protocol={'2_T1_FLASHax_p2xp2_FA30', '1_T2_tRAREax_Ave3_p1xp1'}
protocol=strjoin(protocol,'|')
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol',protocol});
% IMPORT Bruker files
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0,'ExpNo_File',1,'PrcNo_File' ,1);


antcb('update'); %ipdate GUI
dispfiles; %show files

%% ******************************************************************
%%  PART-2  : flash realign/ registration to t2.nii
%% ******************************************************************
% ==============================================
%%   select animals
% ===============================================
antcb('selectdirs','all'); %all animals
% antcb('selectdirs',[1]); %1st animal
mdirs=antcb('getsubjects');  %get animals


% ==============================================
%%   flash: simulate movement/translation over time
% ===============================================
simulateMovement=0;
if simulateMovement==1
    xop(0,'2_T1_FLASHax_p2xp2_FA30_6_1.nii','2_T1_FLASHax_p2xp2_FA30_6_1.nii','ch:trans:[0.2 0.3 0];');  %translated object by [dx,dy,dz] mm (here: 1,0.2,0.3 mm)
    for i=1:length(mdirs)
        f1=fullfile(mdirs{i},'2_T1_FLASHax_p2xp2_FA30_6_1.nii' );
        fref=fullfile(mdirs{i},'2_T1_FLASHax_p2xp2_FA30_5_1.nii' );
        f3=fullfile(mdirs{i},'2_T1_FLASHax_p2xp2_FA30_6_1.nii' );
        [h,d ]=rreslice2target(f1,fref, f3, 0);
        %now just checks (same hdr.mat and visual inspection)
        hf1= spm_vol(fref);
        hf3= spm_vol(f3);
        deviatmat=sum(abs(hf1.mat(:)-hf1.mat(:)));
        disp(['devation in hdr.mat (ref, aligned): ' num2str(deviatmat)]);
        rmricron([],fref,f3); % show in mricron
    end
end

% ==============================================
%%  flash: make 4D 
% ===============================================
z=[];
z.file      = '.*2_T1_FLASHax_p2xp2_FA30_.*.nii';   % % [SELECT] 3D-NIFTIs to convert to 4D-NIFTI
z.fileout   =  'FLASHax_p2xp2_FA30.nii' ;                      % % output filename of 4D-NIFTI
z.sortfiles = [1];                                  % % sort 3D-NIFTIs/filtered NIFTI-files {0|1}; default:[1]
z.dt        = [0];                                  % % datatype (see spm_type); default:[0], 0 means sane datatype as input
z.writelist = [1];                                  % % write textfile with listed merged NIFTIs;  default:[1]
z.isparallel= [0];                                  % % use parallel processing over animals;  default:[0]
xmergenifti4D(0,z)

% ==============================================
%%  flash: realign vols
% ===============================================
method=1;
if method==1
    tic
    % =====================================================
    % #g FUNCTION:    [xrealign_elastix.m]
    %  #yk  Realign a 3d-(time)series/4Dvolume using ELASTIX and mutual information
    % =====================================================
    z=[];
    z.image3D            = { '' };                                                                       % % SELECT: a 3D-volume series to realign (only 1st image is needed to select here)
    z.image4D            = { 'FLASHax_p2xp2_FA30.nii' };                                                 % % SELECT: a 4D-volume to realign
    z.convertDataType    = [0];                                                                         % % converts dataType if 4D volume is to large: [0]no..keep dataType, [16] change to single precision
    z.merge4D            = [1];                                                                          % % merge 3D-series to 4D-volume: [0]no,keep 3D-volumes, [1]save as 4D-volume
    z.prefix             = 'r';                                                                          % % Filename Prefix:specify the string to be prepended to the filenames of the resliced image
    z.outputname         = 'FLASHax_p2xp2_FA30_aligned.nii';                                                                           % % optional: rename outputfile; if empty the output-filename is "prefix"+"inputfilename"
    z.cleanup            = [1];                                                                          % % remove temporary files [0]no,[1]yes
    z.keepConvertedInput = [1];                                                                          % % if "convertDataType" is 16,the converted input will be kept(1) or deleted (0) afterwards
    z.isparallel         = [0];                                                                          % % parallel-processing: [0]no,[1]yes
    %z.paramfile          = 'D:\MATLAB\antx2\mritools\elastix\paramfiles\trafoeuler5_MutualInfo.txt';     % % registration parameterfile
    %z.paramfile          =which('trafoeuler5_MutualInfo.txt');
    z.paramfile          = which('trafoeuler5.txt');
    z.numres             = [1];                                                                          % % number of pyramid resolutions. Larger is more precise & more time-consuming.
    z.niter              = [100];                                                                        % % number of iterations in each resolution level.Larger is more precise & more time-consuming.
    z.interp             = [1];                                                                          % % Interpolation: [0]NN, [1]trilinear, [3] bslpine-order 3
    xrealign_elastix(0,z);
    toc
end
if method==2
    tic
    z=[];
    z.image3D          = { '' };                               % % SELECT: a 3D-volume series to realign (only 1st image is needed to select here)
    z.image4D          = { 'FLASHax_p2xp2_FA30.nii' };         % % SELECT: a 4D-volume to realign
    z.convertDataType  = [0];                                  % % converts dataType if 4D volume is to large: [0]no..keep dataType, [16] change to single precision
    z.merge4D          = [1];                                  % % merge 3D-series to 4D-volume: [0]no,keep 3D-volumes, [1]save as 4D-volume
    z.outputname       = 'FLASHax_p2xp2_FA30_aligned.nii';     % % optional: rename outputfile; if empty the output-filename is "roptions_prefix"+"inputfilename"
    z.isparallel       = [0];                                  % % parallel-processing: [0]no,[1]yes
    z.eoptions_quality = [0.9];                                % % Quality versus speed trade-off {0-1},Highest   quality   (1)   gives   most   precise   results
    z.eoptions_sep     = [1];                                  % % The separation (in mm) between the points sampled in the reference image.
    z.eoptions_fwhm    = [0.5];                                % % SMOOTHING: FWHM of the Gaussian smoothing kernel (mm) applied to the images before estimating
    z.eoptions_rtm     = [0];                                  % % [0]Register  to  first:  Images  are registered to the first image in the series. [1]  Register to mean..
    z.eoptions_interp  = [2];                                  % % Interpolation: Method by which the images are sampled when estimating the optimum transformation.
    z.eoptions_wrap    = [0  0  0];                            % % Wrapping: Directions in the volumes the values should wrap around in.
    z.eoptions_weight  = '';                                   % % Weighting: Optional  weighting  image  to  weight  each  voxel  of  the  reference  image
    z.roptions_which   = [2  0];                               % % Specify the images to reslice..see HELP
    z.roptions_interp  = [4];                                  % % Interpolation: The method by which the images are sampled when being written in a different space.
    z.roptions_wrap    = [0  0  0];                            % % Wrapping: This indicates which directions in the volumes the values should wrap around in.
    z.roptions_mask    = [1];                                  % % MASKING: see HELP
    z.roptions_prefix  = 'r';                                  % % Filename Prefix:specify the string to be prepended to the filenames of the resliced image
    xrealign(0,z);
      toc           
end

% ==============================================
%%   copy&rename  RARE to 't2.nii'
% ===============================================
xrename(0,'1_T2_tRAREax_Ave3_p1xp1_7_1.nii', 't2.nii','copy');

% ==============================================
%%   flash: coregister flash to t2.nii
%%  --slow: %43sec
% ===============================================
if 0
    tic
    z=[];
    z.TASK          = '[100] noSPMregistration, only elastix';                                      % % Task to perform (display before/after and or register)
    z.targetImg1    = { 't2.nii' };                                                                 % % target image [t1], (static/reference image)
    z.sourceImg1    = { 'FLASHax_p2xp2_FA30_aligned.nii' };                                         % % source image [t2], (moved image)
    z.sourceImgNum1 = [1];                                                                          % % if sourceImg has 4 dims use this imageNumber  --> sourceImg(:,:,:,sourceImgNum)
    z.applyImg1     = { '' };                                                                       % % images on which the transformation is applied (do not select the sourceIMG again!)                                                                                                              % % smoothing to apply to 256x256 joint histogram
    z.interpOrder   = 'auto';                                                                       % % interpolation order [0]nearest neighbour, [1] trilinear interpolation, ["auto"] to autodetect interpolation order
    z.warping       = [1];                                                                          % % USE ELASTIX, example..do subsequent nonlinear warping [0|1],
    z.warpParamfile = which('trafoeuler5_MutualInfo.txt');     % % parameterfile used for warping
    z.warpPrefix    = 'c_';                                                                         % % prefix out the output file after warping (if empty, it will overwrite the output of the previously affine registered file)
    z.cleanup       = [1];                                                                          % % remove interim steps
    z.isparallel    = [0];                                                                          % % parallel processing over animals: [0]no,[1]yes
    xcoreg(0,z);
    toc
end

% ==============================================
%%  flash: coregister flash to t2.nii 
%% --faster
%% ok: res/iter: 2/1000->16s, ok
%% ok: res/iter: 2/500->10s, ok
%% ok: res/iter: 1/1000->12s, ok
% ===============================================
parafile=elastixparamfile('copy','pfile','trafoeuler5_MutualInfo.txt','outdir',antcb('getstudypath')   );
paramfile=elastixparamfile('set','pfile',paramfile,'NumberOfResolutions',1, 'MaximumNumberOfIterations',1000); 

tic
z=[];                                                                                                                                                                                                                         
z.TASK          = 100;                                      % % Task to perform (display before/after and or register)                                                                    
z.targetImg1    = { 't2.nii' };                                                                 % % target image [t1], (static/reference image)                                                                               
z.sourceImg1    = { 'FLASHax_p2xp2_FA30_aligned.nii' };                                         % % source image [t2], (moved image)                                                                                          
z.sourceImgNum1 = [1];                                                                          % % if sourceImg has 4 dims use this imageNumber  --> sourceImg(:,:,:,sourceImgNum)                                           
z.applyImg1     = { '' };                                                                       % % images on which the transformation is applied (do not select the sourceIMG again!)                                                                                                              % % smoothing to apply to 256x256 joint histogram                                                                             
z.interpOrder   = 'auto';                                                                       % % interpolation order [0]nearest neighbour, [1] trilinear interpolation, ["auto"] to autodetect interpolation order         
z.warping       = [1];                                                                          % % USE ELASTIX, example..do subsequent nonlinear warping [0|1],                                                              
z.warpParamfile = parafile;     % % parameterfile used for warping                                                                                            
z.warpPrefix    = 'c_';                                                                         % % prefix out the output file after warping (if empty, it will overwrite the output of the previously affine registered file)
z.cleanup       = [1];                                                                          % % remove interim steps                                                                                                      
z.isparallel    = [0];                                                                          % % parallel processing over animals: [0]no,[1]yes                                                                            
xcoreg(0,z);  
toc

%% ******************************************************************
%%  PART-3  : register to standard space
%% ******************************************************************
% check if change of preorienation is necessary!!!
if 0
    %% ========================================================================================
    %%  [3.1] get HTML-file with pre-orientations
    %%      please inspect the HTML-file. Use the best-matching rotation index from the HTML file
    %%      to update the orientType variable in the project file (proj.m).
    %% ========================================================================================
    antcb('getpreorientation','selectdirs',1);% GET HTMLFILE WITH PRE-ORIENTATION FOR TRAFO TO STANDARD-SPACE from 1st animal
    %% ========================================================================================
    %%  [3.2] change 'orientType' variable in project-file
    %%      When inspecting the HTML-file best orientation is [1] which is set in 'orientType' variable
    %%      in project-file, projectfile is saved and reloaded
    %% ========================================================================================
end
antcb('setpreorientation',1);

%% ========================================================================================================================
%%  [3.3] calculate transformation & back-transformation (native-space (NS) -- standard-space (SS))
%%      using parallel-processing
%% =======================================================================================================================
antcb('selectdirs','all');   % select all animal-folders
xwarp3('batch','task',[1:4],'autoreg',1,'parfor',0);

%% ******************************************************************
%%  PART-4  : transform flash to  standard-space (SS)
%% ******************************************************************
% transform flash3D to SS using linear interp
doelastix(1, [], 'c_FLASHax_p2xp2_FA30_aligned.nii'  ,1 ,'local' );


% ==============================================
%%   make HTML with overlay
% ===============================================
z=[];                                                                                                                                                                                                                         
z.backgroundImg = { 'x_t2.nii' };                                         % % [SELECT] Background/reference image (a single file)                                                                                             
z.overlayImg    = { 'x_c_FLASHax_p2xp2_FA30_aligned.nii' };               % % [SELECT] Image to overlay (multiple files possible)                                                                                             
z.outputPath    = '';     % % [SELECT] Outputpath: path to write HTMLfiles and image-folder. Best way: create a new folder "checks" in the study-folder )                     
z.outputstring  = 'flash';                                                % % optional Output string added (suffix) to the HTML-filename and image-directory                                                                  
z.slices        = 'n25';                                                  % % SLICE-SELECTION: Use (1.) "n"+NUMBER: number of slices to plot or (2.) a single number, which plots every nth. image                            
z.dim           = [2];                                                    % % Dimension to plot {1,2,3}: In standard-space this is: {1}transversal,{2}coronal,{3}sagital                                                      
z.size          = [400];                                                  % % Image size in HTML file (in pixels)                                                                                                             
z.grid          = [1];                                                    % % Show line grid on top of image {0,1}                                                                                                            
z.gridspace     = [20];                                                   % % Space between grid lines (in pixels)                                                                                                            
z.gridcolor     = [1  0  0];                                              % % Grid color                                                                                                                                      
z.plots         = [1  1  1];                                              % % images to plot [toggleImg BGimg FGimg], example [1 1 1] plot all three                                                                          
z.cmapB         = 'gray';                                                 % % <optional> specify BG-color; otherwise leave empty                                                                                              
z.cmapF         = 'jet';                                                  % % <optional> specify FG-color; otherwise leave empty                                                                                              
z.showFusedIMG  = [1];                                                    % % <optional> show the fused image                                                                                                                 
z.sliceadjust   = [1];                                                    % % intensity adjust slices separately; [0]no; [1]yes                                                                                               
xcheckreghtml(0,z);   







%% #################################################
% pipeline
% PIG-atlas: from Bruker-import to standardspace ( use donwsampled volume)

%% ==============================================
%% 1.  make ANTx-project
%%     CREATE A PROJECT-FILE WITHOUT GUI: HERE THE PROJECTFILE "proj.m" IS CREATED USING A VOXELSIZE
%%     OF [0.5 0.5 0.5] mm, and the ANIMAL-TEMPLATE "piglet_4weeks_PIGMRI_V21" is used, with species 'piglet4w'
% ===============================================
makeproject('projectname',fullfile(pwd,'proj.m'), 'voxsize',[0.5 0.5 0.5],...
    'wa_refpath','F:\anttemplates\piglet_4weeks_PIGMRI_V21',...
    'wa_species','piglet4w')
ant
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

%% ==============================================
%%   2. IMPORT BRUKER-DATA (use all steps here)
%% ===============================================
% DISPLAY all Bruker-files from 'raw'-folder, PLEASE INSPECT THE TABLE BEFORE DOING THE NEXT STEP
w1=xbruker2nifti(fullfile(pwd,'raw'),0,[],[],'gui',0,'show',1);
 
% FILTER and DISPLAY a list of Bruker files where the protocol name contains 'RARE_8_PigBrain5'
% If more than 1 volume should be imported use vertical bar ('|') and strings contained in the protocol-column
% examples; protocol='RARE_8_PigBrain5|Network-DTI';  (will import 'RARE_8_PigBrain5_Cdkl5' and 'Network-DTI_SE_3D_20dir-Piglet4-Cdkl5')
protocol='RARE_8_PigBrain5';
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol',protocol});
 
% IMPORT Bruker files with the specific protocol names
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',0,'flt',{'protocol',protocol},...
    'paout',fullfile(pwd,'dat'),'ExpNo_File',1);

dispfiles();% check files and folders

%% ========================================================================================
%%   3. downsample and rename structural image ('RARE_8_PigBrain5_Cdkl5_6.nii') as "t2.nii"
%% REASON: 'RARE_8_PigBrain5_Cdkl5_6.nii' is super large/much larger than the atlas
%%      "t2.nii" will be used for transformation to standard space
%% NOTE: for registration we use a donwsampled version, because image is to large (840MB)!!!!
%% =========================================================================================
antcb('selectdirs','all');   % select all animal-folders
xrename(0,'RARE_8_PigBrain5_Cdkl5_6.nii','t2.nii','vr: 0.5 0.5 0.5');% downsample file and name it 't2.nii' (voxelresoulution: 0.5, 0.5,0.5)

%% ========================================================================================
%%   4. get HTML-file with pre-orientations 
%%      please inspect the HTML-file. Use the best-matching rotation index from the HTML file 
%%      to update the orientType variable in the project file (proj.m).
%%  !!NOTE THAT THIS STEP DOES NOT WORK HERE BECAUSE BRAINS OF THAT STUDY ARE RANDOMLY DROPPED INTO THE MR-BORE!!
%% ========================================================================================
antcb('getpreorientation','selectdirs',1);% GET HTMLFILE WITH PRE-ORIENTATION FOR TRAFO TO STANDARD-SPACE from 1st animal
% all brains have a different pre-orientation (don't know why??)--> so we have to obtain the pre-orientation for each animal
% see step-5


%% ========================================================================================
%%   5. because step [4] does not work here...
%%      for each animal use 'examine orientation via HTML-file'  and/or 'get orientation via 3-point selection'  to
%%      obtain a proper preorientation --> make a table (animal x preorientation)
%%     Now; for each animal the  project-file is modified, reloaded, and the first two steps (ini and coreg) are performed
%% ========================================================================================

 % table with animal-names and specific pre-orientations
tb1={    %ANIMAL                            PREORIENTATION
    'YW24_1229_4-weekWTpiglet'              '2.5708 0 0'
    'YW25_0103_4-weekWTpigmale174-7'        '-2.7 4.1 0.15'
    'YW25_0308_4-wk-pig-WT'                 '1.5708 6.1232e-17 -1.570'
};

for i=1:size(tb1,1)
    
    global an
    an.wa.orientType          =tb1{i,2};    % set orientType..this is different for each animal
    an.wa.usePriorskullstrip  =[0];         % brains are already skullstripped
    antcb('saveproject');                   % save projfile
    antcb('reload');                        % reload projfile
    clear an
    drawnow
    
    antcb('selectdirs', tb1{i,1}); drawnow;  %select specific animal
    
    % do only the fisrt 2 steps (ini & coreg)
    xwarp3('batch','task',[1:2],'autoreg',1,'parfor',0);
    
end


%% ========================================================================================================================
%%   6. SEGEMTANTATION (STEP-3) & NONLINEAR REGISTRATION (STEP 4)
%%      calculate transformation & back-transformation (native-space (NS) -- standard-space (SS))
%%      using parallel-processing
%% =======================================================================================================================
antcb('selectdirs','all');   % select all animal-folders
xwarp3('batch','task',[3:4],'autoreg',1,'parfor',1);

 
%% ================================================================
%%  7. transform images from native to standard-space (SS)
%% =================================================================
 
antcb('selectdirs','all'); %select all animals
% transform bias-corrected t2.nii ('mt2.nii') to SS using B-spline interpolation
doelastix(1, [], 'mt2.nii'  ,3 ,'local' );
 
% transform GrayMatter and WhiteMatter Imaget to SS using linear interpolation
doelastix(1, [], {'c1t2.nii' 'c2t2.nii'}  ,1 ,'local' ); 
 
%% ================================================================
%%  8. transform images from standard-space to native-space  (NS)
%% =================================================================
% transform brain-hemisphere mask from standard-space to native-space using NN-interpolation
doelastix(-1, [], {'AVGThemi.nii'}  ,0 ,'local' );
 
%% ====================================================================================
%%  9. region-based image readout from image in standard-space
%%     get region-based paramers of GrayMatter-image in SS using AllenBrain atlas
%% =====================================================================================
z=[];                                                                                                                                                                              
z.files        = { 'x_c1t2.nii' };            % % files used for calculation                                                                                                                
z.fileNameOut  = 'paras_grayMatter_SS';       % % <optional> specific name of the output-file. EMPTY FIELD: use timestamp+paramter for file name                                            
xgetlabels4(0,z);  
 
%% ====================================================================================
%%  10. region-based image readout from image in native-space (NS)
%%      get region-based paramers of GrayMatter-image in NS using AllenBrain atlas
%% =====================================================================================
z=[];
z.files        = {'c1t2.nii'};  % files used for calculation     
z.space        =  'native'  ;% use images from "standard","native" or "other" space 
z.hemisphere   =  'both';   % hemisphere used: "left","right","both" (united)  or "seperate" (left and right separated)
z.fileNameOut  = 'paras_grayMatter_NS';            % % <optional> specific name of the output-file. EMPTY FIELD: use timestamp+paramter for file name                                            
xgetlabels4(0,z);
 
 
 
 % ============================================================================================
%% [11.1] BIG_VOLUME:  trafo ANO.nii from standardspace to native space ('ix_ANO_big.nii')
%%  with the same size as the orig. big image 'RARE_8_PigBrain5_Cdkl5_6.nii' (super large: 840MB)
% =============================================================================================
tic
mdirs=antcb('getsubjects') ;
fref=fullfile(mdirs{1},'RARE_8_PigBrain5_Cdkl5_6.nii');
h=spm_vol(fref);

%-use explicit files:
% files = {'F:\data9\devin_pigRegistation\dat\YW24_1229_4-weekWTpiglet\ANO.nii'};
%-or use filename and selected animals from GUI-listbox: 
files='ANO.nii';
pp.resolution     = h.dim  ;% [520  850  256];                                          
pp.source         =  'intern';                                                 
pp.fileNameSuffix =  '_big0';     % creates 'ix_ANO_big.nii'                                             
fis=doelastix(-1, [],files,0,'local' ,pp);                                                                                                                      
toc

% ===FIX issue off different spaces of  'RARE_8_PigBrain5_Cdkl5_6.nii' and 'ix_ANO_big0.nii'
mdirs=antcb('getsubjects') ;
for i=1:length(mdirs)
    fref=fullfile(mdirs{i},'RARE_8_PigBrain5_Cdkl5_6.nii');
    f1=fullfile(mdirs{i},'ix_ANO_big0.nii');
    f2=fullfile(mdirs{i},'ix_ANO_big.nii');
    rreslice2target(f1, fref, f2, 0);
    try; delete(f1); end
    
    %PLOT OVERLAY OF WITH 10 SLICES (BIG-IMAGE & AND 'ix_ANO_big2.nii')
    slice='n10'; % 10 slices
    [d ] = getslices( fref    ,2,[slice],[],0 );
    [o ] = getslices({fref f2},2,[slice],[],0 );
    d2=imadjust(mat2gray(montageout(permute(d,[1 2 4 3]))));
    o2=imadjust(mat2gray(montageout(permute(o,[1 2 4 3]))));
    imoverlay2(d2,o2);  hfig=gcf;
    addNote(hfig,'text',['____  mdir: <b>' mdirs{i} '</b><br>'],'pos',[0 0  1 .05],'mode','multi');
    set(hfig,'menubar','none');
end
toc
%% #################################################
% pipeline
% DWI-analysis part-1 (SINGLESHELL): Matlab-preprocessing
% - SINGLESHELL-DWI-pipeline covers the following: 
%     make ANTx-project, Brukerimport, renaming files, transform to standardspace, complete DTIprep-routine


%% ===============================================
%% [0]  set parameter (study and raw-data)
%% ===============================================
 
try; antcb('close'); end
cf;clear all, clc, warning off;
 
v.study      ='H:\Daten-2\Imaging\AG_Harms\2025_PSILO\analysis1'; %study-folder
v.paraw      =fullfile(v.study,'raw') ; %Bruker-rawdata-folder
cd(v.study)

%% ==============================================
%% [1]  make ANTx-project
%%     CREATE A PROJECT-FILE WITHOUT GUI: HERE THE PROJECTFILE "proj.m" IS CREATED USING A VOXELSIZE
%%     OF [.07 .07 .07] mm, and the ANIMAL-TEMPLATE "mouse_Allen2017HikishimaLR" is used, with species 'mouse'
% ===============================================
makeproject('projectname',fullfile(v.study,'proj.m'), 'voxsize',[.07 .07 .07],...
    'wa_refpath','D:\MATLAB\anttemplates\mouse_Allen2017HikishimaLR',...
    'wa_species','mouse')

antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"


%% ===============================================
%% [2]  import Bruker data
%% ===============================================
cprintf('*[0 .5 0]',['IMPORT BRUKER DATA '  '\n']);
% DISPLAY all Bruker-files from 'raw'-folder, PLEASE INSPECT THE TABLE BEFORE DOING THE NEXT STEP
w1=xbruker2nifti(v.paraw,0,[],[],'gui',0,'show',1);
% ===============================================
%show TURBORARE
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol','TurboRARE'},...
    'paout',fullfile(v.study,'dat'),'ExpNo_File',0);
%import TURBORARE
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',0,'flt',{'protocol','TurboRARE'},...
    'paout',fullfile(v.study,'dat'),'ExpNo_File',0);
dispfiles;% check files

%% ========[import DWI-file]=======================================

% show DWI-files
protocol='DTI_EPI_seg_60dir';
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',...
    {'protocol',protocol});
% import DWI-files
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',0,'flt',...
    {'protocol',protocol},'PrcNo','0');

dispfiles; %checking files

%% ==============================================
%%  [3] rename files (TurboRARE-file to 't2.nii')
%% ===============================================
cprintf('*[0 .5 0]',['RENAME FILES '  '\n']);
antcb('selectdirs','all');
xrename(0,['.*TurboRARE.*.nii'],'t2.nii','copy');
dispfiles; %checking files

%% ========================================================================================
%%  [4] get HTML-file with pre-orientations 
%%      please inspect the HTML-file. Use the best-matching rotation index from the HTML file 
%%      to update the orientType variable in the project file (proj.m).
%% ========================================================================================
antcb('getpreorientation','selectdirs',1);% GET HTMLFILE WITH PRE-ORIENTATION FOR TRAFO TO STANDARD-SPACE from 1st animal
%% ========================================================================================
%%  [5] change 'orientType' variable in project-file
%%      When inspecting the HTML-file best orientation is [1] which is set in 'orientType' variable 
%%      in project-file, projectfile is saved and reloaded
%% ========================================================================================
antcb('setpreorientation',1);

%% ========================================================================================================================
%%  [6] calculate transformation & back-transformation (native-space (NS) -- standard-space (SS))
%%      using parallel-processing
%% =======================================================================================================================
antcb('selectdirs','all');   % select all animal-folders
xwarp3('batch','task',[1:4],'autoreg',1,'parfor',1);

%% ==============================================
%%  [7] check coregistration 
%% visuall check the progressreport (HTML)  and 
%% use this metric (correlation-approach) to find outliers
%% ===============================================
useMetric=0; %optional to use metric across all animals to identy outliers in registration
if useMetric==1
    z=[];
    z.metric             = [1];                   % % used metric [1]Pearson correlation(R); [2] mutual information (MI)
    z.imageType          = 'gm';                  % % imageType to compare "gm": gray matter image is compared
    z.forceReCreateImage = [0];                   % % force to create image even when exists (warp image to standard-space)
    z.report_dosave      = [1];                   % % save report in checks-folder [0]NO, [1]yes
    z.report_type        = 'html';                % % save report as "html" or "xlsx" file
    z.report_filename    = 'QA_registration';     % % filename to save the report in "checks"-folder
    z.report_addDate     = [1];                   % % add time/dateStamp to the saved report
    xQAregistration(0,z);
end

%% ******************************************************************************************
%% ******************************************************************************************
%%  PART-2: DTI-preprocessing
%% ******************************************************************************************
%% ******************************************************************************************

%% ==============================================
%%   [8] copy the here used DWI-atlas to this study
%% ===============================================
atlassource='D:\MATLAB\atlases\DTI_atlas_31mar20';
[~,atlasname]=fileparts(atlassource);
v.DWIatlas=fullfile(v.study,atlasname);
copyfile(atlassource,v.DWIatlas,'f');

%% =========================================================================
%%  [9] DTIprep-setup  : here we use Single-shell-approach!
%% ==========================================================================
DTIprep('delete'); %delete existing "DTI"-folder
clear d;
[rawdirs]  = spm_select('FPList',v.paraw,'dir'); rawdirs=cellstr(rawdirs); % get raw-dirs
[dwifiles] = spm_select('FPListRec',fullfile(v.study,'dat'),'.*DTI_EPI.*.nii');dwifiles=cellstr(dwifiles); %get DWI-epi-files
[~,dwifilesShort]=fileparts2(dwifiles); 
dwifilesShort=unique(dwifilesShort);

if isempty(char(dwifilesShort))
   error('no DWI-files found..please fix!'); 
end
if length(dwifilesShort)>1;
    error('this is a singleShell-approach..but multiple DWI-files found..please fix!');
end
d.brukerdata     =rawdirs{1} ; % % sample Bruker-rawdata set from one animal to obtain the b-table(s)
d.DTItemplate    =spm_select('FPList',v.DWIatlas,'^DTI.*.nii') ; % % DTI-atlas NIFTI-file
d.DTItemplateLUT =spm_select('FPList',v.DWIatlas,'^DTI.*.txt') ; % % DTI-atlas txt-file with labels
d.DTIfileName    ={char(dwifilesShort)}; % % filenames of the DWI/DTI-files located in animal folders
DTIprep('ini',d);  % % initialize DTIprep-struct and fill requested parameters
DTIprep('import'); % % import b-table and DTItemplate/DTItemplateLU

%% ==============================================
%%  [10] run DTIprep-PREPROCESSING
%% ===============================================
DTIprep; % DTI-open GUI
antcb('selectdirs','all');   % select all animal-folders
DTIprep('run','all');

%% ======================================================================
%%   [11] copy the latest script that is used to export the data to HPC
%% note: the local copy of the script has to be modified accordingly 
%% ..or see DTIprep-Gui -->scripts-button
%% =======================================================================
fi1=which('DTIscript_exportToHPC_makeBatch_21-11-2024.m');
fo1=fullfile(v.study,'b2_export2HPC.m');
copyfile(fi1,fo1,'f');
edit(fo1)
% clear

%% #################################################
% pipeline
% DWI-analysis part-2 (SINGLESHELL): Matlab-transfer files and starterscripts to HPC
% this is a modified local copy of 'DTIscript_exportToHPC_makeBatch_21-11-2024.m'
% ..or see DTIprep-Gui -->scripts-button

%% export to HPC
%% -------------[HPC-TARGET-PATH]-------------------------------------------------------------
paHPCstudy_asW     = 'X:\Imaging\Paul_DTI\2025_PSILO'  ;% HPC-TARGET-path as seen from WINDOWS (asW)

%% ------------[DTI_export4mrtrix-path]------------------------------------------------------------
% [painDat]: WINDOWS-folder withINPUT-data for DTI-processing ; form ["studypath"+"DTI_export4mrtrix"+"dat"]
painDat  = fullfile( 'H:\Daten-2\Imaging\AG_Harms\2025_PSILO\analysis1'    ,...
    'DTI_export4mrtrix');

%% ------------[jobname]-------------------------------------
bash.jobName       = 'psilo'          ; % arbitrary name of jobname in bashfile (no space, no sepcial characters,short)
% --------------------------------------------------------------------------

%______ animals to export to HPC-CLUSTER and USE in batch(s) (use "all" or a numeric vector) ____________
p.numBatchfiles    = 2        ; %number of batchfiles, each batchfile process a subset of animals (default: 1 )
p.animals          = 'all'    ;%animals to copy to HPC: 'all': all inimals from "painDat"-dir
% p.animals        = [1:2]    ;%animals to copy  to HPC: 'all': all inimals from "painDat"-dir, or numeric array ; examples: [1 2 4], [4] or [4,7:10] 

% ----------------[other batch-parameter]--------
bash.jobTime       = '48:00:00'   ; % max-limit on total HPC run time: example: "22:00:00" for 22hours; NOTE: max-allowd time is restricted to 48h ("48:00:00")  ...The 7 days ("7-00") option does not work anymore on our HPC  
bash.jobCPUs       = 100          ; % number of CPUs (cores) per task'; number of CPUs (50 seems to be ok, 120 seems to be a bit better but maybe you must wait to obtain the ressources)
p.copydirs         = 1            ; % copy the data to HPC: [1] yes, [0] no
p.overwriteDirs    = 0            ; % force to overwrite data on HPC: [1]yes, [0] no, if folder exist do not copy data

% --------OTHER PARAMS--------------
p.showBatch        = 0                                                                ; % show batch in extra MATALB-window: [1]yes,[0]no

% ----the following applies only if "p.transferBatch" is "1"
p.transferBatch    = 1;                                                               ; % [0,1]transfer batchfile to HPC; [0]no just show batch(copy/nPaste); [1]yes, write batch(sh-file) to HPC-cluster
p.HPC_hostname     = 's-sc-frontend2.charite.de'                                      ; % HPC-hostname:  old HOSTNAME: 's-sc-test4.charite.de
p.makeExecutable   = 1;                                                               ; % make shellscript executable ('chmod' starter shellscript)
p.condaEnvironment = '/sc-projects/sc-proj-agtiermrt/Daten-2/condaEnvs/dtistuff'      ; % name of the conda-environment (containing mrtrix,fsl,ants); otherwise leave empty ('')
p.start_shfile     = 'run_mrtrix.sh'                                                  ; % shellscript linked in the HPC-batchfile: this file is executed from the starting shellscript (previously:  'rat_exvivo_complete_7expmri.sh' or 'mouse_dti_complete_7texpmri.sh')


%% =======[FOR CHARITE: DO NOT MODIFY THE FOLLOWING PARAMTERS!!!, otherwise specify 'p.paHPCstudy_asL' ]========================================
p.paHPC            = '/sc-projects/sc-proj-agtiermrt/Daten-2'  ; % MAIN-DIR on HPC to store the data (as seen from LINUX; "asL")
p.paHPCstudy_asL   = []                                        ;% for CHARITE: keep empty otherwise specify the target-folder on HPC ..(as seen from LINUX; "asL")
p.paBackup         = 'H:\Daten-2\Imaging\BACKUP_DTI'           ; % backupfolder: essential data can be stored there after processing
%% ======================================================================





%% ========================================================================
%% #ka  ___ internal stuff ___
%% ========================================================================
[~,subdir]=fileparts(painDat);
if strcmp(subdir,'dat')==0
    painDat=fullfile(painDat,'dat');
end


if isempty(p.paHPCstudy_asL)
    [isplit1 fileseps1]=strsplit(paHPCstudy_asW,  paHPCstudy_asW(min(regexpi(paHPCstudy_asW,'[\\/]'))) ); %split
    [isplit2 fileseps2]=strsplit(p.paHPC,  p.paHPC(min(regexpi(p.paHPC,'[\\/]')))) ;
    p.paHPCstudy_asL=strjoin([p.paHPC isplit1(2:end)], fileseps2{1});
end

% return
[~,studyname]=fileparts(paHPCstudy_asW);


%% =====================================================================
%%  [PART-2] copy data to HPC-storage
%% =====================================================================
[dirs] = spm_select('FPList',painDat,'dir','.*');
dirs=cellstr(dirs);

if ischar(p.animals) && strcmp(p.animals,'all')%
    animal_ids=1:length(dirs);
else%numeric
    animal_ids=p.animals;
end

if p.copydirs==1
    iscoping=0;
    
    mkdir(paHPCstudy_asW);
    for i=1:length(dirs)
        if  ~isempty(find(animal_ids==i)) ;% if animalID is specified
            Sdir=dirs{i};
            [pa,animal]=fileparts(Sdir);
            Tdir=fullfile(paHPCstudy_asW,'data', [ 'a' pnum(i,3)],animal);
            
            if exist(Tdir)~=7 || p.overwriteDirs==1
                disp([ 'copying data: '  '[a' pnum(i,3) '] - "' animal  '"   ...wait..' ]);
                copyfile(Sdir,Tdir,'f');
                iscoping=1;
            end
        end %animalID-match
    end%animal
    if iscoping==1
        disp('copy dirs...DONE!');
    end
end

%% =====[write source-file to HPC]==========================================
sf.source=fullfile(fileparts(fileparts(painDat)),'dat');
l={};
l{end+1,1}=['[source]'   sf.source  ];
l{end+1,1}=['[backup]'   p.paBackup ];
l{end+1,1}=['[hostname]' p.HPC_hostname ];
l{end+1,1}=['[HPCtargetdirWin]' paHPCstudy_asW ];
l{end+1,1}=['[HPCtargetdirUnix]' p.paHPCstudy_asL ];
sourcefile=fullfile(paHPCstudy_asW,'source.txt' );
pwrite2file(sourcefile,l);
%% =====[write source-file to study's DTI-folder]======================================
dtipath      =fullfile(fileparts(sf.source),'DTI');
sourcefileDTI=fullfile(dtipath,'source.txt' );
pwrite2file(sourcefileDTI,l);
%% =====================================================================
% EXAMPLE BATCH
% #!/bin/bash
% #SBATCH --job-name=newdire     # Specify job name
% #SBATCH --output=newdire.o%A_%a   # File name for standard output       (alternative: .o%j)
% #SBATCH --error=newdire.e%A_%a    # File name for standard error output (alternative: .e%j)
% #SBATCH --partition=compute    # Specify partition name
% #SBATCH --nodes=1              # Specify number of nodes
% 
% # ____SBATCH --ntasks-per-node=100  # Will request 120 logical CPUs
% 
% #SBATCH --cpus-per-task=100     # Specify number of CPUs (cores) per task  (with 24cpus-->14h)
% #SBATCH --time=22:00:00        # Set a limit on the total run time; example: 22:00:00(22hours) or 7-00(7days)
% #SBATCH --array=1-4            # Specify array elements
% 
% eval "$(conda shell.bash hook)"               # Connect Conda with the bash shell
% conda activate dtistuff        # Activate conda virtual environment
% 
% animalID=$(printf "%03d" $SLURM_ARRAY_TASK_ID)
% # ___ animal [a001]: "20191029CH_Exp8_M01" ___
% cd /sc-projects/sc-proj-agtiermrt/Daten-2/Imaging/Paul_DTI/newHPC_directive_AG_Mundlos/data/a$animalID
% ./../../shellscripts/run_mrtrix.sh


% ==============================================
%% [PART-3] make animal-batch
% ===============================================
space=repmat(' ',[1 10]);
bash.partition='compute';
bash.nodes    =1;

% =====get animal folders==========================================
padat=fullfile(paHPCstudy_asW,'data');
[dirs] = spm_select('List',padat,'dir','^a.*');
animals=cellstr(dirs);
if length(animals)<p.numBatchfiles
    error('more batchfiles than animals...reduce "p.numBatchfiles" ');
end

%% =====get number of animals per charge =============================

chargeIndex=[1:length(animals)]';
n = ceil(numel(animals)/p.numBatchfiles);
p.chargeIndex = reshape([chargeIndex;nan(mod(-numel(chargeIndex),n),1)],n,[]);
%% ===============================================

for ss=1:p.numBatchfiles
    if p.numBatchfiles==1
        addnum='';
    else
        addnum=num2str(ss);
    end
    p.batchFilename    = ['batch_' bash.jobName addnum '.sh']       ;%filename of the batch-file (sh-file)

    % create arrayID
    ChargeIDX=unique(p.chargeIndex(:,ss));
    ChargeIDX(isnan(ChargeIDX))=[];
    ChargeIDX=intersect(ChargeIDX,animal_ids);
    if length(ChargeIDX)==1
        bash.array=[num2str(ChargeIDX) ];
    else
        if any(diff(ChargeIDX)~=1) % not-consecutive numbers
            bash.array= regexprep(strjoin(cellstr(num2str(ChargeIDX)),','),'\s+','');
        else %consecutive numbers
            bash.array=[num2str(min(ChargeIDX)) '-' num2str(max(ChargeIDX))];
        end
    end

    
    o={...
        '#!/bin/bash'
        ['#SBATCH --job-name='           [bash.jobName addnum       ]           '        #Specify job name'  ]
        ['#SBATCH --output='             [bash.jobName addnum  '.o%A_%a' ]   '        #FileName of output with %A(jobID) and %a(array-index);(alternative: .o%j)']
        ['#SBATCH --error='              [bash.jobName addnum  '.e%A_%a' ]   '         #FileName of error with %A(jobID) and %a(array-index);alternative: .e%j)']
        ['']
        ['#SBATCH --partition='          bash.partition         '         # Specify partition name']
        ['#SBATCH --nodes='              num2str(bash.nodes)    '                   # Specify number of nodes']
        ['#SBATCH --cpus-per-task='      num2str(bash.jobCPUs)     '         # Specify number of CPUs (cores) per task' ]
        ['#SBATCH --time='               bash.jobTime           '             # Set a limit on the total run time; example: 22:00:00(22hours) or 7-00(7days)']
        ['#SBATCH --array='              bash.array             '                 # Specify array elements (indices), i.e. indices of of parallel processed dataSets  ' ]
        ''
        
        };
    
    %% =========[older conda-initialization routines]=====
    % ['eval "$(conda shell.bash hook)"               # Connect Conda with the bash shell']
    % ['eval "$(/opt/conda/bin/conda shell.bash hook)" # Conda initialization in the bash shell']
    %% ===============================================
    oconda={};
    if ~isempty(p.condaEnvironment)
        oconda={
            ['source /etc/profile.d/conda.sh                # Conda initialization in the bash shell']
            ['conda activate ' p.condaEnvironment  '        # Activate conda virtual environment']
            };
    end
    o= [o; oconda; {'';''}];
     %% ===============================================
    
    % pamainlx='sc-projects/sc-proj-agtiermrt/Daten-2/Imaging/Paul_DTI/Eranet';
    % pastudylx =['/' strrep(fullfile(pamainlx,studyname),filesep ,'/')];
    
    pastudylx=p.paHPCstudy_asL;
    padatlx   =[pastudylx '/data'];
    pascriptslx =[pastudylx '/shellscripts'];
    
    
    %     % =====get animal folders==========================================
    %     padat=fullfile(paHPCstudy_asW,'data');
    %     [dirs] = spm_select('List',padat,'dir','^a.*');
    %     animals=cellstr(dirs);
    
    animalsExplicitName={};
    for i=1:length(animals)
        animalpath=fullfile(padat, animals{i});
        [dirs] = spm_select('List',animalpath,'dir','^20.*');
        animalsExplicitName{i,1}=dirs;
    end
    
    % =====loop==========================================
    % scriptname ='_test_listdir.sh';
    % scriptname = 'rat_exvivo_complete_7expmri.sh';
    scriptname =p.start_shfile;
    
    r={};
    r{end+1,1}=['animalID=$(printf "%03d" $SLURM_ARRAY_TASK_ID)'     '                #obtain SLURM-array-ID ']; % extract
    
    
    ChargeIDX=p.chargeIndex(:,ss);
    ChargeIDX(isnan(ChargeIDX))=[];
    
    r{end+1,1}=['cd ' padatlx '/' 'a$animalID' ];
    r{end+1,1}=['./../../shellscripts/' scriptname]; %eval script

    r{end+1,1}='';
    r{end+1,1}='';
    r{end+1,1}=['# ===================================================='];
    r{end+1,1}=['#   INFOS:    DIRS   &   ANIMAL NAMES   '];
    r{end+1,1}=['# ===================================================='];

    
    for i=1:length(ChargeIDX)
        
        animalIDtrunk=regexprep(animals{ChargeIDX(i)},'^a',''); %truncated animalID
        if ~isempty(find( animal_ids==str2num(animalIDtrunk) )); %use only this animals
            
            r{end+1,1}=['# ___ animal ['  animals{ChargeIDX(i)} ']: "'  animalsExplicitName{ChargeIDX(i)} '" ___'];
            
            %====[go to animal-path ]======
            %g=['cd ' padatlx '/' animals{ChargeIDX(i)} ];
            %r{end+1,1}=g;
            %clipboard('copy',g); %check
            %c=['. ' pascriptslx '/' scriptname ];
            %c=['./../../shellscripts/' scriptname];
            %r{end+1,1}=c;
            % clipboard('copy',c); %check
            
            %r{end+1,1}='';
        end
    end
    s=[o; r];

   
    % display batch
    if p.showBatch==1
        if p.numBatchfiles==1;         uhelp(s);
        else                 ;         uhelp(s,1);
        end
            
        msg={...
            '-you can copy the content of this window to a file on the HPC cluster'
            '- make it executable: cmod +x "mybatch.sh"'
            '- and run it via: sbatch "mybatch.sh"'
            'on the HPC-cluster'
            '<br>'
            };
        addNote(gcf,'text',msg,'pos',[0.1 .05  .85 .2],'head','Note: HPC-batch','mode','single');
    end
 
    
    % ==============================================
    %%  [4] write batch-file local
    % ===============================================
    batchfilename=fullfile(pwd,p.batchFilename);
    disp(['..writing batch-file to local,current working Dir']);
    pwrite2file(batchfilename,s);
    
    if p.transferBatch==0; return; end
    
     %continue
    % ==============================================
    %%  [4] transfer batch-file to HPC
    % via SSH/SFTP/SCP For Matlab (v2)-package
    % ===============================================
    %e=which('scp_simple_put');
    %if isempty(e) % add package to path
    %    addpath(genpath('_paul_temp_doNotDelete'));
    %end
    [batchPath bathNameTmp batchExt]=fileparts(batchfilename);
    batchName=[bathNameTmp batchExt];
    
    % --------------------------------
    % [4.1] get username and password
    if ss==1
        [p.login p.password] = logindlg('Title','HPC-cluster');
        if isempty(p.login) | isempty(p.password)
            cprintf('*[1 0 0]',['transfering batchfile to HPC aborted (no username/password provided)' '\n']);
            return
        end
        global mpw
        mpw.login =p.login;
        mpw.password=p.password;
    end
    
    % --------------------------------
    % [4.2] transfer batchfile
    % delete file
    cmd=['rm ' batchName];
    command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
    % transfer file via sftp_simple_put
    msg=sftp_simple_put(p.HPC_hostname,p.login,p.password,batchName,'',batchPath);
    
    % --------------------------------
    % [4.3] verify tranfer
    cmd=['[ -f ' batchName  ' ] && echo "File exist" || echo "File does not exist"'];
    command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
    if strfind(strjoin(command_output,char(10)),'File exist')
        cprintf('*[0 .5 0]',['file(' num2str(ss) ') "' batchName '" successfully transfered to HPC-cluster ' '\n']);
    else
        cprintf('*[1 0 0]',['failed to transfer file "' batchName '" to HPC-cluster! ' '\n']);
    end
    % --------------------------------
    % [4.4] make executable
    if p.makeExecutable==1
        % command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,['ls -la ' batchName]);
        cmd=['chmod +x ' batchName ';' ['ls -la ' batchName]  ];
        command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
        if length(strfind(command_output{1}(1:10),'x'))>0
            cprintf('*[0 .5 0]',['file(' num2str(ss) ') "' batchName '" now is executable  ' '\n']);
            disp([' info: ' strjoin(command_output,char(10))]);
        else
            cprintf('*[1 0 0]',['failed to make file "' batchName '" executable!  ' '\n']);
        end
    end
    
    
end %ss several shell-files
disp('Done!');



%% #################################################
% pipeline
% DWI-analysis part-1 (MULTISHELL): Matlab-preprocessing
% - MULTISHELL-DWI-pipeline covers the following: 
%     make ANTx-project, Brukerimport, renaming files, transform to standardspace, complete DTIprep-routine
%% ******************************************************************************************
%% ******************************************************************************************
%%  PART-1: make project, Bruker import/rename files,register to standard space 
%% ******************************************************************************************
%% ******************************************************************************************
%% ===============================================
%% [0]  set parameter (paths of study and raw-data)
%% ===============================================
try; antcb('close'); end
cf;clear all, clc, warning off;
 
v.study      ='H:\Daten-2\Imaging\AG_Pruess\2025_NMDR_LGI1'; %study-folder
v.paraw      =fullfile(v.study,'raw') ; %Bruker-rawdata-folder
cd(v.study);

%% ==============================================
%% [1]  make ANTx-project
%%     CREATE A PROJECT-FILE WITHOUT GUI: HERE THE PROJECTFILE "proj.m" IS CREATED USING A VOXELSIZE
%%     OF [.07 .07 .07] mm, and the ANIMAL-TEMPLATE "mouse_Allen2017HikishimaLR" is used, with species 'mouse'
% ===============================================
makeproject('projectname',fullfile(v.study,'proj.m'), 'voxsize',[.07 .07 .07],...
    'wa_refpath','D:\MATLAB\anttemplates\mouse_Allen2017HikishimaLR',...
    'wa_species','mouse')

antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

%% ==============================================
%%   [2] Bruker import
%% ===============================================
%% make list of all bruker files
w1=xbruker2nifti(paraw,0,[],[],'gui',0,'show',1); %get all Bruker-raw wiles

%% ===============================================
%% inspect and import Bruker DWI-files
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',... %show DWI-files
    {'protocol','DTI_EPI_seg.*dir$'});
w3=xbruker2nifti(w2,0,[],[],'gui',0,'show',0,...       %import files
  'ExpNo_File',0,'overwrite',0);

%% inspect and import Bruker tubrorare-files
w4=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol','T2_TurboRARE'});%show turonrate-files
w5=xbruker2nifti(w4,0,[],[],'gui',0,'show',0, 'ExpNo_File',0,'overwrite',0);%import files
antcb('update'); %update GUI

%% ==============================================
%% [3] copy & rename files 
%% ===============================================
antcb('selectdirs','all'); %select all animals
xrename(0,'04_9_DTI_EPI_seg_b100_6dir.nii'       , 'inDWI_b100.nii',':');
xrename(0,'04_3_DTI_EPI_seg_b900_13dir.nii'      , 'inDWI_b900.nii',':');
xrename(0,'04_5_DTI_EPI_seg_b1600_25dir.nii'     , 'inDWI_b1600.nii',':');
xrename(0,'04_7_DTI_EPI_seg_b2500_37dir.nii'     , 'inDWI_b2500.nii',':');
xrename(0,'02_T2_TurboRARE_MapShim.nii'          , 't2.nii',':');
dispfiles; %count/show fileNames over all animals

%% ==============================================
%%  [4] calc trafo  to SS
%% ===============================================
xwarp3('batch','task',[1:4],'autoreg',1,'parfor',1);

%% ******************************************************************************************
%% ******************************************************************************************
%%  PART-2: DTI-preprocessing
%% ******************************************************************************************
%% ******************************************************************************************
if 0
    cf;clear
    v=struct();
    v.study      =antcb('getstudypath') ; %study-folder
    v.paraw      =fullfile(v.study,'raw') ; %Bruker-rawdata-folder
end

%% ==============================================
%%   [5] copy the here used DWI-atlas to this study
%% ===============================================
atlassource='D:\MATLAB\atlases\DTI_atlas_31mar20';  %path of used DWI/DTI-atlas
[~,atlasname]=fileparts(atlassource);
v.DWIatlas=fullfile(v.study,atlasname);
copyfile(atlassource,v.DWIatlas,'f');

%% =========================================================================
%%  [6] DTIprep-setup  : here we use Single-shell-approach!
%% ==========================================================================
DTIprep('delete'); %delete existing "DTI"-folder
clear d;
[rawdirs]  = spm_select('FPList',v.paraw,'dir'); rawdirs=cellstr(rawdirs); % get raw-dirs
dwifileTag=['^inDWI_.*.nii']; % idential input-string of DWIfiles
[dwifiles] = spm_select('FPListRec',fullfile(v.study,'dat'),dwifileTag);
dwifiles=cellstr(dwifiles); %get DWI-epi-files
[~,dwifilesShort]=fileparts2(dwifiles); 
dwifilesShort=unique(dwifilesShort);
dwifilesShort=natsort(dwifilesShort); %SORT DWI-files in correct order

d.brukerdata     =rawdirs{1} ; % % sample Bruker-rawdata set from one animal to obtain the b-table(s)
d.DTItemplate    =spm_select('FPList',v.DWIatlas,'^DTI.*.nii') ; % % DTI-atlas NIFTI-file
d.DTItemplateLUT =spm_select('FPList',v.DWIatlas,'^DTI.*.txt') ; % % DTI-atlas txt-file with labels
d.DTIfileName    =dwifilesShort ; % % filenames of the DWI/DTI-files located in animal folders
DTIprep('ini',d);  % % initialize DTIprep-struct and fill requested parameters
DTIprep('import'); % % import b-table and DTItemplate/DTItemplateLU

%% ==============================================
%%  [7] run DTIprep-PREPROCESSING
%% ===============================================
DTIprep; % DTI-open GUI
antcb('selectdirs','all');   % select all animal-folders
DTIprep('run','all');

%% ======================================================================
%%   [8] copy the latest script that is used to export the data to HPC
%% note: the local copy of the script has to be modified accordingly 
%% ..or see DTIprep-Gui -->scripts-button
%% =======================================================================
fi1=which('DTIscript_exportToHPC_makeBatch_21-11-2024.m');
fo1=fullfile(v.study,'b2_export2HPC.m');
copyfile(fi1,fo1,'f');
edit(fo1)

%% #################################################
% pipeline
% DWI-analysis part-2 (MULTISHELL): script to transfer files to HPC and create starterscript(s) on local HPC-folder 
% this is a modified local copy of 'DTIscript_exportToHPC_makeBatch_21-11-2024.m'
% ..or see DTIprep-Gui -->scripts-button

% ==============================================
%%   export to HPC
% ===============================================

clear; warning off;

%% ==================================================================
%% variable paramter-settings (please modify accordingly)
%% #r  __MANDATORY INPUTS___
%% ==================================================================
%% FOR CHARITE: only the following paramter have to be set:
% -------------
% [1] paHPCstudy_asW          :HPC-TARGET-PATH for this study, such as "X:\Imaging\Paul_DTI\_test_AG_Wulczyn"
% [2] painDat                 :INPUT-DATA-PATH of form ["studypath"+"DTI_export4mrtrix"], such as: "H:\Daten-2\Imaging\AG_Wulczyn\Arpp21_Nov2022\DTI_export4mrtrix"
% [3] bash.jobName            :shortname of the job, such as "wulc"
% [4] p.animals   (check)     :use 'all' to export all animals or use indices for specific animals [1,2,3...] ...animals are copied to HPC-TARGET-PATH
% [5] p.start_shfile          :starting shellscript, check species and inserted the adaquate shellscript
%% ==============================================

%% -------------[HPC-TARGET-PATH]-------------------------------------------------------------
paHPCstudy_asW     = 'X:\Imaging\Paul_DTI\2025_NMDR_LGI1'  ;% HPC-TARGET-path as seen from WINDOWS (asW)

%% ------------[DTI_export4mrtrix-path]------------------------------------------------------------
% [painDat]: WINDOWS-folder withINPUT-data for DTI-processing ; form ["studypath"+"DTI_export4mrtrix"+"dat"]
painDat  = fullfile( 'H:\Daten-2\Imaging\AG_Pruess\2025_NMDR_LGI1'    ,...
    'DTI_export4mrtrix');

%% ------------[jobname]-------------------------------------
bash.jobName       = 'lg1'          ; % arbitrary name of jobname in bashfile (no space, no sepcial characters,short)
% --------------------------------------------------------------------------

%______ animals to export to HPC-CLUSTER and USE in batch(s) (use "all" or a numeric vector) ____________
p.numBatchfiles    = 4        ; %number of batchfiles, each batchfile process a subset of animals (default: 1 )
p.animals          = 'all'    ;%animals to copy to HPC: 'all': all inimals from "painDat"-dir
% p.animals        = [1:2]    ;%animals to copy  to HPC: 'all': all inimals from "painDat"-dir, or numeric array ; examples: [1 2 4], [4] or [4,7:10] 

% ----------------[other batch-parameter]--------
bash.jobTime       = '48:00:00'   ; % max-limit on total HPC run time: example: "22:00:00" for 22hours; NOTE: max-allowd time is restricted to 48h ("48:00:00")  ...The 7 days ("7-00") option does not work anymore on our HPC  
bash.jobCPUs       = 16          ; % number of CPUs (cores) per task'; number of CPUs (50 seems to be ok, 120 seems to be a bit better but maybe you must wait to obtain the ressources)
p.copydirs         = 1            ; % copy the data to HPC: [1] yes, [0] no
p.overwriteDirs    = 0            ; % force to overwrite data on HPC: [1]yes, [0] no, if folder exist do not copy data

% --------OTHER PARAMS--------------
p.showBatch        = 0                                                                ; % show batch in extra MATALB-window: [1]yes,[0]no

% ----the following applies only if "p.transferBatch" is "1"
p.transferBatch    = 4;                                                               ; % [0,1]transfer batchfile to HPC; [0]no just show batch(copy/nPaste); [1]yes, write batch(sh-file) to HPC-cluster
p.HPC_hostname     = 's-sc-frontend2.charite.de'                                      ; % HPC-hostname:  old HOSTNAME: 's-sc-test4.charite.de
p.makeExecutable   = 1;                                                               ; % make shellscript executable ('chmod' starter shellscript)
p.condaEnvironment = '/sc-projects/sc-proj-agtiermrt/Daten-2/condaEnvs/dtistuff'      ; % name of the conda-environment (containing mrtrix,fsl,ants); otherwise leave empty ('')
p.start_shfile     = 'run_mrtrix.sh'                                                  ; % shellscript linked in the HPC-batchfile: this file is executed from the starting shellscript (previously:  'rat_exvivo_complete_7expmri.sh' or 'mouse_dti_complete_7texpmri.sh')


%% =======[FOR CHARITE: DO NOT MODIFY THE FOLLOWING PARAMTERS!!!, otherwise specify 'p.paHPCstudy_asL' ]========================================
p.paHPC            = '/sc-projects/sc-proj-agtiermrt/Daten-2'  ; % MAIN-DIR on HPC to store the data (as seen from LINUX; "asL")
p.paHPCstudy_asL   = []                                        ;% for CHARITE: keep empty otherwise specify the target-folder on HPC ..(as seen from LINUX; "asL")
p.paBackup         = 'H:\Daten-2\Imaging\BACKUP_DTI'           ; % backupfolder: essential data can be stored there after processing
%% ======================================================================





%% ========================================================================
%% #ka  ___ internal stuff ___
%% ========================================================================
[~,subdir]=fileparts(painDat);
if strcmp(subdir,'dat')==0
    painDat=fullfile(painDat,'dat');
end


if isempty(p.paHPCstudy_asL)
    [isplit1 fileseps1]=strsplit(paHPCstudy_asW,  paHPCstudy_asW(min(regexpi(paHPCstudy_asW,'[\\/]'))) ); %split
    [isplit2 fileseps2]=strsplit(p.paHPC,  p.paHPC(min(regexpi(p.paHPC,'[\\/]')))) ;
    p.paHPCstudy_asL=strjoin([p.paHPC isplit1(2:end)], fileseps2{1});
end

% return
[~,studyname]=fileparts(paHPCstudy_asW);


%% =====================================================================
%%  [PART-2] copy data to HPC-storage
%% =====================================================================
[dirs] = spm_select('FPList',painDat,'dir','.*');
dirs=cellstr(dirs);

if ischar(p.animals) && strcmp(p.animals,'all')%
    animal_ids=1:length(dirs);
else%numeric
    animal_ids=p.animals;
end

if p.copydirs==1
    iscoping=0;
    
    mkdir(paHPCstudy_asW);
    for i=1:length(dirs)
        if  ~isempty(find(animal_ids==i)) ;% if animalID is specified
            Sdir=dirs{i};
            [pa,animal]=fileparts(Sdir);
            Tdir=fullfile(paHPCstudy_asW,'data', [ 'a' pnum(i,3)],animal);
            
            if exist(Tdir)~=7 || p.overwriteDirs==1
                disp([ 'copying data: '  '[a' pnum(i,3) '] - "' animal  '"   ...wait..' ]);
                copyfile(Sdir,Tdir,'f');
                iscoping=1;
            end
        end %animalID-match
    end%animal
    if iscoping==1
        disp('copy dirs...DONE!');
    end
end

%% =====[write source-file to HPC]==========================================
sf.source=fullfile(fileparts(fileparts(painDat)),'dat');
l={};
l{end+1,1}=['[source]'   sf.source  ];
l{end+1,1}=['[backup]'   p.paBackup ];
l{end+1,1}=['[hostname]' p.HPC_hostname ];
l{end+1,1}=['[HPCtargetdirWin]' paHPCstudy_asW ];
l{end+1,1}=['[HPCtargetdirUnix]' p.paHPCstudy_asL ];
sourcefile=fullfile(paHPCstudy_asW,'source.txt' );
pwrite2file(sourcefile,l);
%% =====[write source-file to study's DTI-folder]======================================
dtipath      =fullfile(fileparts(sf.source),'DTI');
sourcefileDTI=fullfile(dtipath,'source.txt' );
pwrite2file(sourcefileDTI,l);
%% =====================================================================
% EXAMPLE BATCH
% #!/bin/bash
% #SBATCH --job-name=newdire     # Specify job name
% #SBATCH --output=newdire.o%A_%a   # File name for standard output       (alternative: .o%j)
% #SBATCH --error=newdire.e%A_%a    # File name for standard error output (alternative: .e%j)
% #SBATCH --partition=compute    # Specify partition name
% #SBATCH --nodes=1              # Specify number of nodes
% 
% # ____SBATCH --ntasks-per-node=100  # Will request 120 logical CPUs
% 
% #SBATCH --cpus-per-task=100     # Specify number of CPUs (cores) per task  (with 24cpus-->14h)
% #SBATCH --time=22:00:00        # Set a limit on the total run time; example: 22:00:00(22hours) or 7-00(7days)
% #SBATCH --array=1-4            # Specify array elements
% 
% eval "$(conda shell.bash hook)"               # Connect Conda with the bash shell
% conda activate dtistuff        # Activate conda virtual environment
% 
% animalID=$(printf "%03d" $SLURM_ARRAY_TASK_ID)
% # ___ animal [a001]: "20191029CH_Exp8_M01" ___
% cd /sc-projects/sc-proj-agtiermrt/Daten-2/Imaging/Paul_DTI/newHPC_directive_AG_Mundlos/data/a$animalID
% ./../../shellscripts/run_mrtrix.sh


% ==============================================
%% [PART-3] make animal-batch
% ===============================================
space=repmat(' ',[1 10]);
bash.partition='compute';
bash.nodes    =1;

% =====get animal folders==========================================
padat=fullfile(paHPCstudy_asW,'data');
[dirs] = spm_select('List',padat,'dir','^a.*');
animals=cellstr(dirs);
if length(animals)<p.numBatchfiles
    error('more batchfiles than animals...reduce "p.numBatchfiles" ');
end

%% =====get number of animals per charge =============================

chargeIndex=[1:length(animals)]';
n = ceil(numel(animals)/p.numBatchfiles);
p.chargeIndex = reshape([chargeIndex;nan(mod(-numel(chargeIndex),n),1)],n,[]);
%% ===============================================

for ss=1:p.numBatchfiles
    if p.numBatchfiles==1
        addnum='';
    else
        addnum=num2str(ss);
    end
    p.batchFilename    = ['batch_' bash.jobName addnum '.sh']       ;%filename of the batch-file (sh-file)

    % create arrayID
    ChargeIDX=unique(p.chargeIndex(:,ss));
    ChargeIDX(isnan(ChargeIDX))=[];
    ChargeIDX=intersect(ChargeIDX,animal_ids);
    if length(ChargeIDX)==1
        bash.array=[num2str(ChargeIDX) ];
    else
        if any(diff(ChargeIDX)~=1) % not-consecutive numbers
            bash.array= regexprep(strjoin(cellstr(num2str(ChargeIDX)),','),'\s+','');
        else %consecutive numbers
            bash.array=[num2str(min(ChargeIDX)) '-' num2str(max(ChargeIDX))];
        end
    end

    
    o={...
        '#!/bin/bash'
        ['#SBATCH --job-name='           [bash.jobName addnum       ]           '        #Specify job name'  ]
        ['#SBATCH --output='             [bash.jobName addnum  '.o%A_%a' ]   '        #FileName of output with %A(jobID) and %a(array-index);(alternative: .o%j)']
        ['#SBATCH --error='              [bash.jobName addnum  '.e%A_%a' ]   '         #FileName of error with %A(jobID) and %a(array-index);alternative: .e%j)']
        ['']
        ['#SBATCH --partition='          bash.partition         '         # Specify partition name']
        ['#SBATCH --nodes='              num2str(bash.nodes)    '                   # Specify number of nodes']
        ['#SBATCH --cpus-per-task='      num2str(bash.jobCPUs)     '         # Specify number of CPUs (cores) per task' ]
        ['#SBATCH --time='               bash.jobTime           '             # Set a limit on the total run time; example: 22:00:00(22hours) or 7-00(7days)']
        ['#SBATCH --array='              bash.array             '                 # Specify array elements (indices), i.e. indices of of parallel processed dataSets  ' ]
        ''
        
        };
    
    %% =========[older conda-initialization routines]=====
    % ['eval "$(conda shell.bash hook)"               # Connect Conda with the bash shell']
    % ['eval "$(/opt/conda/bin/conda shell.bash hook)" # Conda initialization in the bash shell']
    %% ===============================================
    oconda={};
    if ~isempty(p.condaEnvironment)
        oconda={
            ['source /etc/profile.d/conda.sh                # Conda initialization in the bash shell']
            ['conda activate ' p.condaEnvironment  '        # Activate conda virtual environment']
            };
    end
    o= [o; oconda; {'';''}];
     %% ===============================================
    
    % pamainlx='sc-projects/sc-proj-agtiermrt/Daten-2/Imaging/Paul_DTI/Eranet';
    % pastudylx =['/' strrep(fullfile(pamainlx,studyname),filesep ,'/')];
    
    pastudylx=p.paHPCstudy_asL;
    padatlx   =[pastudylx '/data'];
    pascriptslx =[pastudylx '/shellscripts'];
    
    
    %     % =====get animal folders==========================================
    %     padat=fullfile(paHPCstudy_asW,'data');
    %     [dirs] = spm_select('List',padat,'dir','^a.*');
    %     animals=cellstr(dirs);
    
    animalsExplicitName={};
    for i=1:length(animals)
        animalpath=fullfile(padat, animals{i});
        [dirs] = spm_select('List',animalpath,'dir','^20.*');
        animalsExplicitName{i,1}=dirs;
    end
    
    % =====loop==========================================
    % scriptname ='_test_listdir.sh';
    % scriptname = 'rat_exvivo_complete_7expmri.sh';
    scriptname =p.start_shfile;
    
    r={};
    r{end+1,1}=['animalID=$(printf "%03d" $SLURM_ARRAY_TASK_ID)'     '                #obtain SLURM-array-ID ']; % extract
    
    
    ChargeIDX=p.chargeIndex(:,ss);
    ChargeIDX(isnan(ChargeIDX))=[];
    
    r{end+1,1}=['cd ' padatlx '/' 'a$animalID' ];
    r{end+1,1}=['./../../shellscripts/' scriptname]; %eval script

    r{end+1,1}='';
    r{end+1,1}='';
    r{end+1,1}=['# ===================================================='];
    r{end+1,1}=['#   INFOS:    DIRS   &   ANIMAL NAMES   '];
    r{end+1,1}=['# ===================================================='];

    
    for i=1:length(ChargeIDX)
        
        animalIDtrunk=regexprep(animals{ChargeIDX(i)},'^a',''); %truncated animalID
        if ~isempty(find( animal_ids==str2num(animalIDtrunk) )); %use only this animals
            
            r{end+1,1}=['# ___ animal ['  animals{ChargeIDX(i)} ']: "'  animalsExplicitName{ChargeIDX(i)} '" ___'];
            
            %====[go to animal-path ]======
            %g=['cd ' padatlx '/' animals{ChargeIDX(i)} ];
            %r{end+1,1}=g;
            %clipboard('copy',g); %check
            %c=['. ' pascriptslx '/' scriptname ];
            %c=['./../../shellscripts/' scriptname];
            %r{end+1,1}=c;
            % clipboard('copy',c); %check
            
            %r{end+1,1}='';
        end
    end
    s=[o; r];

   
    % display batch
    if p.showBatch==1
        if p.numBatchfiles==1;         uhelp(s);
        else                 ;         uhelp(s,1);
        end
            
        msg={...
            '-you can copy the content of this window to a file on the HPC cluster'
            '- make it executable: cmod +x "mybatch.sh"'
            '- and run it via: sbatch "mybatch.sh"'
            'on the HPC-cluster'
            '<br>'
            };
        addNote(gcf,'text',msg,'pos',[0.1 .05  .85 .2],'head','Note: HPC-batch','mode','single');
    end
 
    
    % ==============================================
    %%  [4] write batch-file local
    % ===============================================
    batchfilename=fullfile(pwd,p.batchFilename);
    disp(['..writing batch-file to local,current working Dir']);
    pwrite2file(batchfilename,s);
    
    if p.transferBatch==0; return; end
    
     %continue
    % ==============================================
    %%  [4] transfer batch-file to HPC
    % via SSH/SFTP/SCP For Matlab (v2)-package
    % ===============================================
    %e=which('scp_simple_put');
    %if isempty(e) % add package to path
    %    addpath(genpath('_paul_temp_doNotDelete'));
    %end
    [batchPath bathNameTmp batchExt]=fileparts(batchfilename);
    batchName=[bathNameTmp batchExt];
    
    % --------------------------------
    % [4.1] get username and password
    if ss==1
        [p.login p.password] = logindlg('Title','HPC-cluster');
        if isempty(p.login) | isempty(p.password)
            cprintf('*[1 0 0]',['transfering batchfile to HPC aborted (no username/password provided)' '\n']);
            return
        end
        global mpw
        mpw.login =p.login;
        mpw.password=p.password;
    end
    
    % --------------------------------
    % [4.2] transfer batchfile
    % delete file
    cmd=['rm ' batchName];
    command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
    % transfer file via sftp_simple_put
    msg=sftp_simple_put(p.HPC_hostname,p.login,p.password,batchName,'',batchPath);
    
    % --------------------------------
    % [4.3] verify tranfer
    cmd=['[ -f ' batchName  ' ] && echo "File exist" || echo "File does not exist"'];
    command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
    if strfind(strjoin(command_output,char(10)),'File exist')
        cprintf('*[0 .5 0]',['file(' num2str(ss) ') "' batchName '" successfully transfered to HPC-cluster ' '\n']);
    else
        cprintf('*[1 0 0]',['failed to transfer file "' batchName '" to HPC-cluster! ' '\n']);
    end
    % --------------------------------
    % [4.4] make executable
    if p.makeExecutable==1
        % command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,['ls -la ' batchName]);
        cmd=['chmod +x ' batchName ';' ['ls -la ' batchName]  ];
        command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
        if length(strfind(command_output{1}(1:10),'x'))>0
            cprintf('*[0 .5 0]',['file(' num2str(ss) ') "' batchName '" now is executable  ' '\n']);
            disp([' info: ' strjoin(command_output,char(10))]);
        else
            cprintf('*[1 0 0]',['failed to make file "' batchName '" executable!  ' '\n']);
        end
    end
    
    
end %ss several shell-files
disp('Done!');

%% #################################################
% pipeline
% DWI-analysis EXPORT TO BIH-HPC:  script to transfer files to BIH-HPC & create starterscript(s) on local HPC-folder
% USE THIS FILE IF YOU WORK ON BIH-HPC (BIH-HEALTH) NOT CHARITE-HPC
% ==============================================
%%   export DWI-data to BIH-HPC
% ===============================================
%% ==================================================================
%% CHANGE the following parameter:
% -------------
% [1] HPC_hostname            :name of HPC-hostName
% [2] paHPCstudy_asW          :HPC-TARGET-PATH for this study, such as "M:\Imaging\DTI\AG_Mueller_Mainz_revis"
% [3] painDat                 :INPUT-DATA-PATH of form ["studypath"+"DTI_export4mrtrix"], such as: "H:\Daten-2\Imaging\Paul\data1\AG_Mueller_Mainz_revis\DTI_export4mrtrix"
% [4] bash.jobName            :shortname of the job, such as "mue"
% [5] p.animals   (check)     :use 'all' to export all animals or use indices for specific animals [1,2,3...] ...animals are copied to HPC-TARGET-PATH
% [6] p.start_shfile          :starting shellscript, check species and inserted the adaquate shellscript
%% ==============================================

clear; warning off;

%% ==================================================================
%% variable paramter-settings (please modify accordingly)
%% #r  __MANDATORY INPUTS___
%% ==================================================================
%% FOR CHARITE: only the following paramter have to be set/checked:
% -------------
% [1] HPC_hostname            :name of HPC-hostName
% [2] paHPCstudy_asW          :HPC-TARGET-PATH for this study, such as "X:\Imaging\Paul_DTI\_test_AG_Wulczyn"
% [3] painDat                 :INPUT-DATA-PATH of form ["studypath"+"DTI_export4mrtrix"], such as: "H:\Daten-2\Imaging\AG_Wulczyn\Arpp21_Nov2022\DTI_export4mrtrix"
% [4] bash.jobName            :shortname of the job, such as "wulc"
% [5] p.animals   (check)     :use 'all' to export all animals or use indices for specific animals [1,2,3...] ...animals are copied to HPC-TARGET-PATH
% [6] p.start_shfile          :starting shellscript, check species and inserted the adaquate shellscript
%% ==============================================

%% -------------[HPC-Hostname]-------------------------------------------------------------
% p.HPC_hostname   = 's-sc-frontend2.charite.de'                                    ; % charite-HPC  
p.HPC_hostname     = 'hpc-login-1-public.cubi.bihealth.org'                           ; % BIH-HPC-hostname
%% -------------[HPC-TARGET-PATH]-------------------------------------------------------------
% paHPCstudy_asW     = 'X:\Imaging\Paul_DTI\AG_Penack_ICANS'  ;% CHARITE-HPC-TARGET-path as seen from WINDOWS (asW)
paHPCstudy_asW       = 'M:\Imaging\DTI\AG_Mueller_Mainz_revis'  ;% BIH-HPC-TARGET-path as seen from WINDOWS (asW)
%% ------------[DTI_export4mrtrix-path]------------------------------------------------------------
% [painDat]: WINDOWS-folder withINPUT-data for DTI-processing ; form ["studypath"+"DTI_export4mrtrix"+"dat"]
painDat  = fullfile( 'H:\Daten-2\Imaging\Paul\data1\AG_Mueller_Mainz_revis'    ,...
    'DTI_export4mrtrix');
%% ------------[jobname]-------------------------------------
bash.jobName       = 'mue'          ; % arbitrary name of jobname in bashfile (no space, no sepcial characters,short)
% --------------------------------------------------------------------------

%% ______ animals to export to HPC-CLUSTER and USE in batch(s) (use "all" or a numeric vector) ____________
p.numBatchfiles    = 1        ; %number of batchfiles, each batchfile process a subset of animals (default: 1 )
p.animals          = 'all'    ;%animals to copy to HPC: 'all': all inimals from "painDat"-dir
% p.animals        = [1:2]    ;%animals to copy  to HPC: 'all': all inimals from "painDat"-dir, or numeric array ; examples: [1 2 4], [4] or [4,7:10]

% ----------------[other batch-parameter]--------
bash.jobTime       = '48:00:00'   ; % max-limit on total HPC run time: example: "22:00:00" for 22hours; NOTE: max-allowd time is restricted to 48h ("48:00:00")  ...The 7 days ("7-00") option does not work anymore on our HPC
bash.jobCPUs       = 48           ; % number of CPUs (cores) per task'; number of CPUs (50 seems to be ok, 120 seems to be a bit better but maybe you must wait to obtain the ressources)
p.copydirs         = 1            ; % copy the data to HPC: [1] yes, [0] no
p.overwriteDirs    = 0            ; % force to overwrite data on HPC: [1]yes, [0] no, if folder exist do not copy data
% --------OTHER PARAMS--------------
p.showBatch        = 0                                                                ; % show batch in extra MATALB-window: [1]yes,[0]no
% ----the following applies only if "p.transferBatch" is "1"
p.transferBatch    = 1;                                                               ; % [0,1]transfer batchfile to HPC; [0]no just show batch(copy/nPaste); [1]yes, write batch(sh-file) to HPC-cluster
p.makeExecutable   = 1;                                                               ; % make shellscript executable ('chmod' starter shellscript)
p.start_shfile     = 'run_mrtrix.sh'                                                  ; % shellscript linked in the HPC-batchfile: this file is executed from the starting shellscript (previously:  'rat_exvivo_complete_7expmri.sh' or 'mouse_dti_complete_7texpmri.sh')
% p.condaEnvironment = '/sc-projects/sc-proj-agtiermrt/Daten-2/condaEnvs/dtistuff'      ; % name of the conda-environment (containing mrtrix,fsl,ants); otherwise leave empty ('')

%% ==============================================================
% HPC-SPECIFIC CONFIGURATION
% Automatically determined from p.HPC_hostname
% ==============================================================
switch lower(p.HPC_hostname)
    % ==========================================================
    case {'s-sc-frontend1.charite.de', 's-sc-frontend2.charite.de'}
        % ==========================================================
        p.HPC_name = 'charite';
        % Storage paths
        p.paHPC_asW = 'X:\';
        p.paHPC     = '/sc-projects/sc-proj-agtiermrt/Daten-2';
        % SLURM
        bash.partition = 'com{{}}pute';
        % Conda
        p.condaInit = 'source /etc/profile.d/conda.sh';
        p.condaEnvironment = ...
            '/sc-projects/sc-proj-agtiermrt/Daten-2/condaEnvs/dtistuff';
        % ==========================================================
    case 'hpc-login-1-public.cubi.bihealth.org'
        % ==========================================================
        p.HPC_name = 'BIH';
        % Storage paths
        p.paHPC_asW = 'M:\';
        p.paHPC     = '/data/cephfs-1/work/groups/infante';
        % SLURM
        bash.partition = 'medium';
        % Conda
        p.condaInit = 'source ~/.bashrc';
        p.condaEnvironment = '"$DTISTUFF"';
        % ==========================================================
    otherwise
        % ==========================================================
        error('Unknown HPC hostname: %s', p.HPC_hostname);
end

%% =======[FOR CHARITE: DO NOT MODIFY THE FOLLOWING PARAMTERS!!!, otherwise specify 'p.paHPCstudy_asL' ]========================================
% p.paHPC            = '/sc-projects/sc-proj-agtiermrt/Daten-2'  ; % MAIN-DIR on HPC to store the data (as seen from LINUX; "asL")
% p.paHPC            = '/data/cephfs-1/work/groups/infante/Imaging/DTI/'  ; % MAIN-DIR on HPC to store the data (as seen from LINUX; "asL")
p.paHPCstudy_asL   = []                                        ;% for CHARITE: keep empty otherwise specify the target-folder on HPC ..(as seen from LINUX; "asL")
p.paBackup         = 'H:\Daten-2\Imaging\BACKUP_DTI'           ; % backupfolder: essential data can be stored there after processing

%% ========================================================================
%% #ka  ___ internal stuff ___
%% ========================================================================
[~,subdir]=fileparts(painDat);
if strcmp(subdir,'dat')==0
    painDat=fullfile(painDat,'dat');
end
if isempty(p.paHPCstudy_asL)
    [isplit1 fileseps1]=strsplit(paHPCstudy_asW,  paHPCstudy_asW(min(regexpi(paHPCstudy_asW,'[\\/]'))) ); %split
    [isplit2 fileseps2]=strsplit(p.paHPC,  p.paHPC(min(regexpi(p.paHPC,'[\\/]')))) ;
    p.paHPCstudy_asL=strjoin([p.paHPC isplit1(2:end)], fileseps2{1});
end
[~,studyname]=fileparts(paHPCstudy_asW);

%% =====================================================================
%%  [PART-2] copy data to HPC-storage
%% =====================================================================
[dirs] = spm_select('FPList',painDat,'dir','.*');
dirs=cellstr(dirs);
if ischar(p.animals) && strcmp(p.animals,'all')%
    animal_ids=1:length(dirs);
else%numeric
    animal_ids=p.animals;
end
if p.copydirs==1
    iscoping=0;
    mkdir(paHPCstudy_asW);
    for i=1:length(dirs)
        if  ~isempty(find(animal_ids==i)) ;% if animalID is specified
            Sdir=dirs{i};
            [pa,animal]=fileparts(Sdir);
            Tdir=fullfile(paHPCstudy_asW,'data', [ 'a' pnum(i,3)],animal);
            if exist(Tdir)~=7 || p.overwriteDirs==1
                disp([ 'copying data: '  '[a' pnum(i,3) '] - "' animal  '"   ...wait..' ]);
                copyfile(Sdir,Tdir,'f');
                iscoping=1;
            end
        end %animalID-match
    end%animal
    if iscoping==1
        disp('copy dirs...DONE!');
    end
end

%% =====[write source-file to HPC]==========================================
sf.source=fullfile(fileparts(fileparts(painDat)),'dat');
l={};
l{end+1,1}=['[source]'           sf.source  ];
l{end+1,1}=['[backup]'           p.paBackup ];
l{end+1,1}=['[hostname]'         p.HPC_hostname ];
l{end+1,1}=['[HPC_name]'         p.HPC_name      ];
l{end+1,1}=['[HPCtargetdirWin]'  paHPCstudy_asW ];
l{end+1,1}=['[HPCtargetdirUnix]' p.paHPCstudy_asL ];
sourcefile=fullfile(paHPCstudy_asW,'source.txt' );
pwrite2file(sourcefile,l);
% =====[write source-file  also to study's DTI-folder]========================
dtipath      =fullfile(fileparts(sf.source),'DTI');
sourcefileDTI=fullfile(dtipath,'source.txt' );
pwrite2file(sourcefileDTI,l);

% ==============================================
%% [PART-3] make animal-batch
% ===============================================
space=repmat(' ',[1 10]);
bash.nodes    =1;
% =====get animal folders===============================
padat=fullfile(paHPCstudy_asW,'data');
[dirs] = spm_select('List',padat,'dir','^a.*');
animals=cellstr(dirs);
if length(animals)<p.numBatchfiles
    error('more batchfiles than animals...reduce "p.numBatchfiles" ');
end
%% =====get number of animals per charge ==========
chargeIndex=[1:length(animals)]';
n = ceil(numel(animals)/p.numBatchfiles);
p.chargeIndex = reshape([chargeIndex;nan(mod(-numel(chargeIndex),n),1)],n,[]);
%% ===============================================
for ss=1:p.numBatchfiles
    if p.numBatchfiles==1
        addnum='';
    else
        addnum=num2str(ss);
    end
    p.batchFilename    = ['batch_' bash.jobName addnum '.sh']       ;%filename of the batch-file (sh-file)
    ChargeIDX=unique(p.chargeIndex(:,ss));    % create arrayID
    ChargeIDX(isnan(ChargeIDX))=[];
    ChargeIDX=intersect(ChargeIDX,animal_ids);
    if length(ChargeIDX)==1
        bash.array=[num2str(ChargeIDX) ];
    else
        if any(diff(ChargeIDX)~=1) % not-consecutive numbers
            bash.array= regexprep(strjoin(cellstr(num2str(ChargeIDX)),','),'\s+','');
        else %consecutive numbers
            bash.array=[num2str(min(ChargeIDX)) '-' num2str(max(ChargeIDX))];
        end
    end
    % --- potential parameters for slurm batch on BIH-HPC  ---
    % #!/bin/bash
    % #SBATCH --job-name=mue
    % #SBATCH --output=mue.o%A_%a
    % #SBATCH --error=mue.e%A_%a
    % #SBATCH --partition=medium
    % #SBATCH --constraint=cascadelake
    % #SBATCH --nodes=1
    % #SBATCH --ntasks=1
    % #SBATCH --cpus-per-task=48
    % #SBATCH --hint=nomultithread
    % #SBATCH --mem=200G
    % #SBATCH --time=48:00:00
    % #SBATCH --array=1-5
    %% ===============================================
    o = {};
    o{end+1,1} = '#!/bin/bash';
    o{end+1,1} = ['#SBATCH --job-name='      bash.jobName addnum            '        #Specify job name'];
    o{end+1,1} = ['#SBATCH --output='        bash.jobName addnum '.o%A_%a'   '        #FileName of output with %A(jobID) and %a(array-index);(alternative: .o%j)'];
    o{end+1,1} = ['#SBATCH --error='         bash.jobName addnum '.e%A_%a'   '        #FileName of error with %A(jobID) and %a(array-index);alternative: .e%j)'];
    o{end+1,1} = '';
    o{end+1,1} = ['#SBATCH --partition='     bash.partition                 '        # Specify partition name'];
    if strcmp(p.HPC_name,'BIH')
        o{end+1,1}=  ['#SBATCH --constraint=cascadelake # Restrict job to nodes with Intel Cascade Lake CPU'];
    end
    o{end+1,1} = ['#SBATCH --nodes='         num2str(bash.nodes)             '        # Specify number of nodes'];
    if strcmp(p.HPC_name,'BIH')
        o{end+1,1}=  ['#SBATCH --ntasks=1'];
        o{end+1,1}=  ['#SBATCH --hint=nomultithread'];
        o{end+1,1}=  ['#SBATCH --mem=200G'];
        
    end
    o{end+1,1} = ['#SBATCH --cpus-per-task=' num2str(bash.jobCPUs)           '        # Specify number of CPUs (cores) per task'];
    o{end+1,1} = ['#SBATCH --time='          bash.jobTime                   '        # Set a limit on the total run time; example: 22:00:00(22hours) or 7-00(7days)'];
    o{end+1,1} = ['#SBATCH --array='         bash.array                     '        # Specify array elements (indices), i.e. indices of parallel processed dataSets'];
    % =========[older conda-initialization routines]=====
    % ['eval "$(conda shell.bash hook)"               # Connect Conda with the bash shell']
    % ['eval "$(/opt/conda/bin/conda shell.bash hook)" # Conda initialization in the bash shell']
    % =========[HPC-specific conda initialization and exports]=====
    oconda = {};
    if ~isempty(p.condaEnvironment)
        oconda={
            [p.condaInit                          '    # Conda initialization in the bash shell' ]
            ['conda activate ' p.condaEnvironment '    # Activate conda virtual environment']
            ['export MRTRIX_NTHREADS=$SLURM_CPUS_PER_TASK']
            ['export OMP_NUM_THREADS=$SLURM_CPUS_PER_TASK']
            };
    end
    o = [o; oconda;];
    
    if strcmp(p.HPC_name,'BIH')
        %         # ========= Hardware and resource information =========
        o{end+1,1} = ['export MRTRIX_NTHREADS=$SLURM_CPUS_PER_TASK'];
        o{end+1,1} = [''];
        o{end+1,1} = ['# ========= Hardware and resource information ========='];
        o{end+1,1} = ['echo "Hostname: $(hostname)"'];
        o{end+1,1} = ['echo "Start time: $(date)"'];
        o{end+1,1} = ['echo "Allocated CPUs: $SLURM_CPUS_PER_TASK"'];
        o{end+1,1} = ['echo "MRtrix threads: $MRTRIX_NTHREADS"'];
        o{end+1,1} = ['echo "CPU affinity:"'];
        o{end+1,1} = ['grep Cpus_allowed_list /proc/self/status'];
        o{end+1,1} = ['lscpu'];
        o{end+1,1} = [''];
    end
    %% ==========[make animalList at the end]=====================================
    pastudylx   =p.paHPCstudy_asL;
    padatlx     =[pastudylx '/data'];
    pascriptslx =[pastudylx '/shellscripts'];
    animalsExplicitName={};
    for i=1:length(animals)
        animalpath=fullfile(padat, animals{i});
        [dirs] = spm_select('List',animalpath,'dir','^20.*');
        animalsExplicitName{i,1}=dirs;
    end
    scriptname =p.start_shfile;
    ChargeIDX=p.chargeIndex(:,ss);
    ChargeIDX(isnan(ChargeIDX))=[];
    r={};
    r{end+1,1} = ['# ========= Animal processing ========='];
    r{end+1,1}=['animalID=$(printf "%03d" $SLURM_ARRAY_TASK_ID)'     '                #obtain SLURM-array-ID ']; % extract
    r{end+1,1}=['cd ' padatlx '/' 'a$animalID' ];
    r{end+1,1}=['./../../shellscripts/' scriptname]; %eval script
    r{end+1,1}='';
    r{end+1,1}='echo "End time: $(date)"';
    r{end+1,1}='';
    r{end+1,1}=['# ===================================================='];
    r{end+1,1}=['#   INFOS:    DIRS   &   ANIMAL NAMES   '];
    r{end+1,1}=['# ===================================================='];
    for i=1:length(ChargeIDX)
        animalIDtrunk=regexprep(animals{ChargeIDX(i)},'^a',''); %truncated animalID
        if ~isempty(find( animal_ids==str2num(animalIDtrunk) )); %use only this animals
            r{end+1,1}=['# ___ animal ['  animals{ChargeIDX(i)} ']: "'  animalsExplicitName{ChargeIDX(i)} '" ___'];;
        end
    end
    s=[o; r];
    %% ==== display batch ===========================================
    if p.showBatch==1
        if p.numBatchfiles==1;         uhelp(s);
        else                 ;         uhelp(s,1);
        end
        msg={...
            '-you can copy the content of this window to a file on the HPC cluster'
            '- make it executable: cmod +x "mybatch.sh"'
            '- and run it via: sbatch "mybatch.sh"'
            'on the HPC-cluster'
            '<br>'
            };
        addNote(gcf,'text',msg,'pos',[0.1 .05  .85 .2],'head','Note: HPC-batch','mode','single');
    end
    % ==============================================
    %%  [4] write batch-file local
    % ===============================================
    batchfilename=fullfile(pwd,p.batchFilename);
    disp(['..writing batch-file to local,current working Dir']);
    pwrite2file(batchfilename,s);
    if p.transferBatch==0; return; end
    % ==============================================
    %%  [4] transfer batch-file to HPC
    % via SSH/SFTP/SCP For Matlab (v2)-package
    % ===============================================
    %e=which('scp_simple_put');
    %if isempty(e) % add package to path
    %    addpath(genpath('_paul_temp_doNotDelete'));
    %end
    [batchPath bathNameTmp batchExt]=fileparts(batchfilename);
    batchName=[bathNameTmp batchExt];
    % --------------------------------
    % [4.1] get username and password
    if ss==1
        [p.login p.password] = logindlg('Title','HPC-cluster');
        if isempty(p.login) | isempty(p.password)
            cprintf('*[1 0 0]',['transfering batchfile to HPC aborted (no username/password provided)' '\n']);
            return
        end
        global mpw
        mpw.login =p.login;
        mpw.password=p.password;
    end
    % --------------------------------
    % [4.2] transfer batchfile
    % delete file
    cmd=['rm ' batchName];
    command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
    % transfer file via sftp_simple_put
    msg=sftp_simple_put(p.HPC_hostname,p.login,p.password,batchName,'',batchPath);
    % --------------------------------
    % [4.3] verify tranfer
    cmd=['[ -f ' batchName  ' ] && echo "File exist" || echo "File does not exist"'];
    command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
    if strfind(strjoin(command_output,char(10)),'File exist')
        cprintf('*[0 .5 0]',['file(' num2str(ss) ') "' batchName '" successfully transfered to HPC-cluster ' '\n']);
    else
        cprintf('*[1 0 0]',['failed to transfer file "' batchName '" to HPC-cluster! ' '\n']);
    end
    % --------------------------------
    % [4.4] make executable
    if p.makeExecutable==1
        % command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,['ls -la ' batchName]);
        cmd=['chmod +x ' batchName ';' ['ls -la ' batchName]  ];
        command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
        if length(strfind(command_output{1}(1:10),'x'))>0
            cprintf('*[0 .5 0]',['file(' num2str(ss) ') "' batchName '" now is executable  ' '\n']);
            disp([' info: ' strjoin(command_output,char(10))]);
        else
            cprintf('*[1 0 0]',['failed to make file "' batchName '" executable!  ' '\n']);
        end
    end
end %ss several shell-files
disp('Done!');





%% #################################################
% pipeline
% Estimate T1 maps from Variable Flip Angle (VFA)
% Estimate quantitative T1 maps from Variable Flip Angle (VFA) MRI data using the ROCKETSHIP toolbox.
% 
% STEPS
% [1]: Copy and rename vfa-files of pre-& post-injection
% [2]: Estimate quantitative T1 maps for pre-& post-injection data
% [2]: Calculate: Delta_R1, change in longitudinal relaxation rate (R1) between the pre- and post-contrast acquisition


cf;clear
v.study           =antcb('getstudypath');                            %get current ANTx-study
v.path_Rocketship ='D:\MATLAB\ROCKETSHIP-master_2016\ROCKETSHIP-master'; %ROCKETSHIP-PATH (win-server)
%v.path_Rocketship ='F:\data10\rocketship_wrapper\ROCKETSHIP-master'; %ROCKETSHIP-PATH (me)


antcb('selectdirs','all'); % select all animals from ANTx-listbox

%% ==============================================
%% [1]  RENAME coregisterd VFA-files
%% ==============================================
% copy and rename all files of form '^c_0.*T1_map.*.nii':
% such as  :'c_04_1_VFA_T1_map_5deg.nii', 'c_06_2_VFA_T1_map_postInj_10deg.nii'...
% to "c_VFA_T1_map_*.nii"
% such as: 'c_VFA_T1_map_5deg.nii', 'c_VFA_T1_map_10deg.nii'..
% by removing the 2nd and 3rd token after underscore
% REASON: OBTAIN IDENTICAL FILENAMES ACROSS ALL ANIMALS
%% ===============================================

xrename(0,'^c_0.*T1_map.*.nii', '@removetoken($i,"_","[2:3]")',':');


%% ================================================================================
%% [2a]  RUN ROCKETSHIP:  Estimate quantitative T1 maps for [PRE]-INJECTION-DATA
%   --> resulting file: T1_map_t1_fa_linear_fit_VFA_T1map_real.nii
%% ================================================================================
  z=[];
  z.inputfiles         = {...
      'c_VFA_T1_map_5deg.nii'                                                  % % Input VFA NIfTI images. File order must exactly match rs_parameters (flip angles).
      'c_VFA_T1_map_10deg.nii'
      'c_VFA_T1_map_20deg.nii'
      'c_VFA_T1_map_35deg.nii'
      'c_VFA_T1_map_50deg.nii' };
  z.Nifti4D_name       = 'VFA_T1map.nii';                                      % % Name of the temporary 4D NIfTI file created for ROCKETSHIP from the individual VFA images.
  z.subdirName         = 'sub_rs';                                             % % Temporary processing subdirectory.
  z.mask               = 'ix_AVGTmask.nii';                                    % % Optional binary brain mask to restrict fitting to brain tissue. Improves speed and reduces noise-driven fitting errors.
  z.maskDilationSize   = [3];                                                  % % Number of voxels by which the brain mask is dilated before fitting. 0 disables dilation; higher values increase coverage but may include non-brain tissue.
  z.path_Rocketship    = v.path_Rocketship;                                    % % Full path to ROCKETSHIP installation folder. Required to locate core fitting functions and scripts.
  z.rs_output_basename = 'T1_map';                                             % % Base name for all output maps (e.g., T1_map.nii, T1_map_R2.nii). Defines naming convention for all results of this run.
  z.rs_fit_type        = 't1_fa_linear_fit';                                   % % Defines the fitting model used for T1 estimation. "t1_fa_linear_fit" performs linearized VFA T1 mapping using flip angle data.
  z.rs_parameters      = [5  10  20  35  50];                                  % % Flip angles (degrees) used for VFA T1 fitting. Must exactly match acquisition order and values for correct T1 estimation.
  z.rs_tr              = [15];                                                 % % Repetition time (TR) used in the acquisition (ms). Critical parameter for accurate T1 estimation in VFA models.
  z.rs_xy_smooth_size  = [0];                                                  % % Gaussian smoothing kernel size applied before fitting (in-plane only). 0 = no smoothing. Larger values improve SNR but reduce spatial resolution.
  z.rs_rsquared        = [-1];                                                 % % R² threshold for voxel inclusion. -1 disables thresholding; otherwise voxels with poor fit quality are excluded.
  z.rs_odd_echoes      = [0];                                                  % % If enabled (1), only odd echoes are used for fitting. For standard VFA T1 mapping this should remain 0.
  z.rs_number_cpus     = [5];                                                  % % Number of CPU cores used for parallel fitting. Higher values speed up computation but depend on system limits and MATLAB Parallel Toolbox.
  z.cleanup            = [1];                                                  % % Delete the temporary processing directory after completion.; default [1]
  xRocketship_wrapper(0,z);
  
%% ===============================================================================
%% [2B]  RUN ROCKETSHIP:  Estimate quantitative T1 maps for [POST]-INJECTION-DATA 
% rocketship:  POST-INJECTION
% --> resulting file: T1_map_t1_fa_linear_fit_VFA_T1map_post_real.nii 
%% ===============================================================================
  z=[];                                                                                                                                                                                                                                          
  z.inputfiles         = { 'c_VFA_T1_map_postInj_5deg.nii'                     % % Input VFA NIfTI images. File order must exactly match rs_parameters (flip angles).
                           'c_VFA_T1_map_postInj_10deg.nii'                                                                                                                                                                                      
                           'c_VFA_T1_map_postInj_20deg.nii'                                                                                                                                                                                      
                           'c_VFA_T1_map_postInj_35deg.nii'                                                                                                                                                                                      
                           'c_VFA_T1_map_postInj_50deg.nii' };                                                                                                                                                                                   
  z.Nifti4D_name       = 'VFA_T1map_post.nii';                                 % % Name of the temporary 4D NIfTI file created for ROCKETSHIP from the individual VFA images.                                                  
  z.subdirName         = 'sub_rs';                                             % % Temporary processing subdirectory.     
  z.mask               = 'ix_AVGTmask.nii';                                    % % Optional binary brain mask to restrict fitting to brain tissue. Improves speed and reduces noise-driven fitting errors.
  z.maskDilationSize   = [3];                                                  % % Number of voxels by which the brain mask is dilated before fitting. 0 disables dilation; higher values increase coverage but may include non-brain tissue.    
  z.path_Rocketship    = v.path_Rocketship;                                    % % Full path to ROCKETSHIP installation folder. Required to locate core fitting functions and scripts.
  z.rs_output_basename = 'T1_map';                                             % % Base name for all output maps (e.g., T1_map.nii, T1_map_R2.nii). Defines naming convention for all results of this run.                                       
  z.rs_fit_type        = 't1_fa_linear_fit';                                   % % Defines the fitting model used for T1 estimation. "t1_fa_linear_fit" performs linearized VFA T1 mapping using flip angle data.                                
  z.rs_parameters      = [5  10  20  35  50];                                  % % Flip angles (degrees) used for VFA T1 fitting. Must exactly match acquisition order and values for correct T1 estimation.                                     
  z.rs_tr              = [15];                                                 % % Repetition time (TR) used in the acquisition (ms). Critical parameter for accurate T1 estimation in VFA models.                                               
  z.rs_xy_smooth_size  = [0];                                                  % % Gaussian smoothing kernel size applied before fitting (in-plane only). 0 = no smoothing. Larger values improve SNR but reduce spatial resolution.             
  z.rs_rsquared        = [-1];                                                 % % R² threshold for voxel inclusion. -1 disables thresholding; otherwise voxels with poor fit quality are excluded.                                              
  z.rs_odd_echoes      = [0];                                                  % % If enabled (1), only odd echoes are used for fitting. For standard VFA T1 mapping this should remain 0.                                                       
  z.rs_number_cpus     = [5];                                                  % % Number of CPU cores used for parallel fitting. Higher values speed up computation but depend on system limits and MATLAB Parallel Toolbox.                    
  z.cleanup            = [1];                                                  % % Delete the temporary processing directory after completion.; default [1]                                                                                                                          
  xRocketship_wrapper(0,z);

%% ==============================================
%%  [3] Calculate: Delta_R1
%% ==============================================
% Delta_R1 represents the change in the longitudinal relaxation rate (R1) between the pre- and post-contrast 
% acquisitions:         Delta_R1 = R1_post - R1_pre     where   R1 = 1 / T1    (T1 in seconds, R1 in s^-1).
% Since Rocketship outputs T1 maps in milliseconds, the conversion used is:
%                       Delta_R1 = 1./(T1_post/1000) - 1./(T1_pre/1000)
% Delta_R1 is directly proportional to the concentration of many gadolinium-based contrast agents and is 
% therefore commonly used as the input for quantitative permeability analysis (e.g. Patlak or Tofts pharmaco-
% kinetic models). Compared with T1, the R1 parameter changes approximately linearly with contrast agent 
% concentration. Positive values indicate shortening of T1 after contrast administration (increased R1), 
% whereas values close to zero indicate little or no detectable contrast uptake.
%% ===============================================
z=[];                                                                                                                                                                                                                                          
z.niftis     = {'T1_map_t1_fa_linear_fit_VFA_T1map_real.nii'
                'T1_map_t1_fa_linear_fit_VFA_T1map_post_real.nii'  };   % %  << select IMAGE(S) to manipulate                                                                                                                                                                                                                                                                                                                          
z.evalstring = '1./(@i2/1000) - 1./(@i1/1000)';                         % % string to evaluate->see help                                                                                                                                       
z.outName    = 'Delta_R1.nii';                                          % % outputname: <string><cell> or  use "@xxx" to use the prefix "xx", otherwise define N-outputNames                                                                   
z.outDir     = 'local';                                                 % % <<select the output directory:  ["local"] refers to local mouseDir                                                                                                 
xcalc(0,z); 
  

%% #################################################
% pipeline
% CESL-pipline 

% CESL (Chemical Exchange Saturation Transfer / spin-lock MRI) acquires a series of T1rho-weighted
% images at different spin-lock times (TSL). The signal decay across TSL is fitted with a
% mono-exponential model to estimate the T1rho relaxation rate (R1rho) for each voxel.
% In this pipeline, CESL data are registered, fitted, averaged and finally converted to delta-R1rho maps.
% 
% *** STEPS *** 
%  [1] Make project                                                                                
%  [2] Import Bruker-data                                                                          
%  [3] Copy and rename turborare as 't2.nii'                                                       
%  [4] Get pre-orientation wrt. standard-space                                                    
%  [5] Register to standard space                                                                  
%  [6] Copy & rename "_T1rho"-files                                                                  
%  [7] WITHIN-REGISTRATION: rigidly-2D-register all T1rho-files to first T1rho-file using 1st slice
%  [8] ACROSS-REGISTRATION: rigidly 2D-register c_T1rho_2DG*-files to t2.nii                       
%  [9] Transform AVGTmask to native space                                                          
% [10] Extract  AVGTmask slice                                                                    
% [11] Calculate relaxation time: mono-exponential fit of c_c_T1rho_-files                        
% [12] Get mean over consecutive rho-images                                                       
% [13] Make delta R1rho (in percent) for each of the 35 R1rho_-maps   
%% ===============================================

 
cf; clear;
v.study='H:\Daten-2\Imaging\AG_Boehm_Sturm\circadianStroke_tutorial'; %study-DIR
v.paraw=fullfile(v.study,'raw'); %Bruker-raw-data-DIR
cd(v.study);
 
 
% ==============================================
%%   [1] Make project
% ===============================================
makeproject('projectname',fullfile(pwd,'proj.m'), 'voxsize',[.07 .07 .07],...
    'wa_refpath','D:\MATLAB\anttemplates\mouse_Allen2017HikishimaLR',...
    'wa_species','mouse')
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"
 
% ==============================================
%%   [2] Import Bruker-data
% ===============================================
w1=xbruker2nifti(v.paraw,0,[],[],'gui',0,'show',1); %GET ALL Bruker raw-data files
 
%[A] FILTER: TURBORARE
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol','TurboRARE'});
% import TURBORARE
xbruker2nifti(w2,0,[],[],'gui',0,'show',0);
 
%[B]FILTER: _T1rho_
w3=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol','_T1rho_'});
% import all '_T1rho_'-data with ExpNo & PrcNo ad fileName-suffix
xbruker2nifti(w3,0,[],[],'gui',0,'show',0,'ExpNo_File',1,'PrcNo_File',1);
 
antcb('update'); %update ANTx-animal listbox
dispfiles; %show imported NIFTIs
 
% ==============================================
%% [3] Copy and rename turborare as 't2.nii'
% ===============================================
antcb('selectdirs','all');   % select all animal-folders
xrename(0, '.*T2_Turbo','t2.nii',':');
 
% ==============================================
%% [4]  Get pre-orientation wrt. standard-space 
% ===============================================
% check if change of preorienation is necessary!!!
if 0
    % ========================================================================================
    %  [4.1] get HTML-file with pre-orientations
    %      please inspect the HTML-file. Use the best-matching rotation index from the HTML file
    %      to update the orientType variable in the project file (proj.m).
    % ========================================================================================
    antcb('getpreorientation','selectdirs',1);% GET HTMLFILE WITH PRE-ORIENTATION FOR TRAFO TO STANDARD-SPACE from 1st animal
    % ========================================================================================
    %  [4.2] change 'orientType' variable in project-file
    %      When inspecting the HTML-file best orientation is [1] which is set in 'orientType' variable
    %      in project-file, projectfile is saved and reloaded
    % ========================================================================================
    antcb('setpreorientation',1); %set this pre-orientation
end
 
% ========================================================================================================================
%%  [5] Register to standard space 
% calculate transformation & back-transformation (native-space (NS) -- standard-space (SS))
% =======================================================================================================================
antcb('selectdirs','all');   % select all animal-folders
xwarp3('batch','task',[1:4],'autoreg',1,'parfor',1);
 
% ==============================================
%% [6] Copy & rename "_T1rho"-files
% 05_01_T1rho_pre2DG.nii  --> T1rho_2DG__001.nii
%  ...
% 05_35_T1rho_post2DG.nii--> T1rho_2DG__035.nii
% ===============================================
mdirs=antcb('getsubjects'); %get fullpath-animal-DIRS
for i=1:length(mdirs)
    pdisp(i,1);
    pam=mdirs{i};
   % [fis] = spm_select('List',pam,'^04_.*_T1rho_.*2DG.*.nii$|^05_.*_T1rho_.*2DG.*.nii$');    fis=cellstr(fis);
    [fis] = spm_select('List',pam,'_.*_T1rho_.*2DG.*.nii$');    fis=cellstr(fis);
    if length(fis)~=35;         keyboard;     end  % go in debug-mode if there are no 35 files
 
    fisout =cellfun(@(a){[ 'T1rho_2DG__' a  '.nii' ]}, pnum(1:length(fis),3) ); %list with new output-names
    for j=1:length(fis)
        f1=fullfile(pam,fis{j})    ;%old name       
        f2=fullfile(pam,fisout{j}) ;%new name
        copyfile(f1,f2,'f');
    end
    
    %write log-file with input &output
    t1=[fis fisout  ];
    f3=fullfile(pam, 'check_rename_T1rhofiles.txt'   ) ;
    t2=plog([],[ {'old' 'new'}; t1    ],0, ['files' ]);
    pwrite2file(f3, t2  );
    showinfo2([' logfile'],f3);
end
 
% ================================================================================
%% [7] WITHIN-REGISTRATION: rigidly-2D-register all T1rho-files to first T1rho-file using 1st slice
% apply registration-params to the other slices:  
% input: T1rho_*-files; output: c_T1rho_*-files
% =================================================================================
[files] = spm_select('List',mdirs{1},['^' 'T1rho_' '.*.nii']); files=cellstr(files);%get T1rho-files
 
z=[];                                                                                                                                                                                                                                                                
z.targetFile                = files(1 )     ;% { 'T1rho_2DG__001.nii' };   % % target image (single 3D-NIFTI-file)                                                                                                            
z.sourceFiles               = files(2:end)  ;                              % % source images (1/more 3D-NIFTI-files)                                                                                                                                                                          
z.slice                     = [1];% use 1st slice                          % % slice  to register (3rd dimension), registration parameter will be applied to the other slices                                                 
z.sliceDimension            = [3];% from this volume-dimension             % % slice is taken from this dimension {1|2|3}; default: [3]                                                                                       
z.parameterFiles            = { which('parameters_Rigid2D.txt') };         % % Elastix-2D-paramer-files (rigid,affine or Bspline), single or multiple files                                                                   
z.interpOrder               = 'auto';                                      % % interpolation: [0] nearest neighbour, [1] bilinear interpolation, [3] spline interpolation, order 3, ["auto"] to autodetect interpolation order
z.prefix                    = 'c_';                                        % % file prefix of the output file (if empty, "c" is used  )                                                                                       
z.cleanup                   = [1];                                         % % do cleanup. Remove temporary processing folder, {0|1|2}; default: [1]                                                                          
z.isParallel                = [1];                                         % % parallel processing over sourceFiles , {0|1}; default: [0]                                                                                     
z.MaximumNumberOfIterations = [];                                          % % number of iterations (if empty use number of iterations as specified in parameter-file)                                                        
z.isParallel                = [1];                                         % % parallel processing over sourceFiles , {0|1}; default: [0]                                                                                     
z.MaximumNumberOfIterations = [];                                          % % number of iterations (if empty use number of iterations as specified in parameter-file)
z.NumberOfResolutions       = [1];                                         % % number of resolution (if empty use number of resolutions as specified in parameter-file)                                                       
xcoreg2D_singleSlice(0,z); 
 
% ==============================================
%% [8] ACROSS-REGISTRATION: rigidly 2D-register c_T1rho_2DG*-files to t2.nii
% using 1st slice of 1st volume of ^c_T1rho, registered to 20th slice of t2.nii
% apply registration-params to the other slices:
% as 2D-registration:  input: c_T1rho_*-files & t2.nii; output: c_c_T1rho_*-files
% ===============================================
targetSlice=20; % this is the t2:nii-slice with matches with c_T1rho_2DG    
 
z=[];
z.targetFile                = { 't2.nii' };                                % % target image (single 3D-NIFTI-file)
z.sourceFile                = { 'c_T1rho_2DG__001.nii' };                  % % source images (single 3D-NIFTI-file)
z.applyFile                 = { '^c_T1rho' }; %apply to all c_T1rho_2DG*-files       % % apply images  (1/more 3D-NIFTI-files)
z.targetSlice               = targetSlice;                                 % % slice of target  to register (3rd dimension)
z.sourceSlice               = [1]; %use 1st slice of c_T1rho_2DG  for 2D-registration   % % slice of source  to register (3rd dimension)
z.parameterFiles            = { which('parameters_Rigid2D.txt') };     % % Elastix-2D-paramer-files (rigid,affine or Bspline), single or multiple files
z.interpOrder               = [1];                                         % % interpolation: [0] nearest neighbour, [1] bilinear interpolation, [3] spline interpolation, order 3, ["auto"] to autodetect interpolation order
z.prefix                    = 'c_';                                        % % file prefix of the output file (if empty, "c_" is used  )
z.cleanup                   = [1];                                         % % do cleanup. Remove temporary processing folder, {0|1|2}; default: [1]
z.delete_targetSlice        = [1];                                         % % delete target slice,{0|1}. This interim file is used only for registration
z.delete_sourceSlice        = [1];                                         % % delete source slice,{0|1}. This interim file is used only for registration
z.delete_registeredSlice    = [1];                                         % % delete registered source slice,{0|1}. This is the interim output of the registration
z.isParallel                = [1];                                         % % parallel processing: [0] no ; [1] over animals; [2] over applyfiles ; {0|1|2}; default: [0]
z.MaximumNumberOfIterations = [];                                          % % number of iterations (if empty use number of iterations as specified in parameter-file)
z.isParallel  = [0];
xcoreg2D_singleSlice_arbSlice(0,z);
 
% ==============================================
%  check: make HTML-overlay in "checks"-DIR
% ===============================================
z=[];
z.backgroundImg = { 't2.nii' };                                            % % [SELECT] Background/reference image (a single file)
z.overlayImg    = { 'c_c_T1rho_2DG__001.nii' };                            % % [SELECT] Image to overlay (multiple files possible)
z.outputPath    = fullfile(antcb('getstudypath'), 'checks');     % % [SELECT] Outputpath: path to write HTMLfiles and image-folder. Best way: create a new folder "checks" in the study-folder )
z.outputstring  = 'T1regT2space';                                          % % optional Output string added (suffix) to the HTML-filename and image-directory
z.slices        = targetSlice ;%targetSlice-1:targetSlice+2;%'1';          % % SLICE-SELECTION: Use (1.) "n"+NUMBER: number of slices to plot or (2.) a single number, which plots every nth. image
z.dim           = [1];                                                     % % Dimension to plot {1,2,3}: In standard-space this is: {1}transversal,{2}coronal,{3}sagital
z.size          = [400];                                                   % % Image size in HTML file (in pixels)
z.grid          = [1];                                                     % % Show line grid on top of image {0,1}
z.gridspace     = [20];                                                    % % Space between grid lines (in pixels)
z.gridcolor     = [1  0  0];                                               % % Grid color
z.cmapB         = '';                                                      % % <optional> specify BG-color; otherwise leave empty
% z.cmapF         = 'cbrewer("qual","Set3",120)';                                                  % % <optional> specify FG-color; otherwise leave empty
z.cmapF         = 'gray';                                                  % % <optional> specify FG-color; otherwise leave empty
z.showFusedIMG  = [0];                                                     % % <optional> show the fused image
z.sliceadjust   = [0];                                                     % % intensity adjust slices separately; [0]no; [1]yes
xcheckreghtml(0,z);
 
% ==============================================
%% [9] Transform AVGTmask to native space
% ===============================================
doelastix(-1   , [],      'AVGTmask.nii'   ,0 ,'local' );
 
% ==============================================
%% [10] Extract  AVGTmask slice
% ===============================================
slice=20; %xtract this slice
show=1;
for i=1:length(mdirs)
    f1=fullfile(mdirs{i},'ix_AVGTmask.nii');
    f2=fullfile(mdirs{i},'ix_AVGTmask_slice.nii');
    extract_slice(f1,f2,slice,1,show);
end
 
% ==============================================
%% [11] Calculate relaxation time: mono-exponential fit of c_c_T1rho_-files
% Nonlinear FIT separately for each CESL map (maps: ...001-035)
% Uses a brain mask and parallel processing
% input: c_c_T1rho_2DG__001.nii,c_c_T1rho_2DG__002.nii,...,c_c_T1rho_2DG__035.nii
% output: R1rho_-files (R1rho_001.nii,R1rho_002.nii,...,R1rho_035.nii)
% NOTE: z.TSL: SPIN-LOCK TIMES can be obtained from the TSL-file located in the respective ExpNo-DIR in the Bruker-raw-data
%       or selected via left z.TSL-icon from the xCESL_monoexpfit-GUI
% ===============================================
z=[];
z.file          = { 'c_c_T1rho_2DG__001.nii' };    % % First CESL map (NIfTI)
z.fit_othermaps = [1];                             % % Fit all other maps of this series
z.fitmethod     = 'nonlinear';                     % % Fitting method: {linear|nonlinear}
z.mask          = { 'ix_AVGTmask_slice.nii' };     % % Binary brain mask (2D NIfTI) (2D-NIFTI): example "ix_AVGTmask_slice.nii"
z.TSL           = [5000  10000  20000  30000  40000  50000  60000  70000  80000  90000  100000  150000  200000];     % % Spin-lock times (number must match 3rd dimension of CESL map)
z.TSL_unit      = 'us';                            % % units of SPIN-LOCK TIMES: [s] seconds; [ms] milliseconds; [us] microseconds
z.outPrefix     = 'R1rho_';                        % % refix of output file (a  numeric suffix (such as "001" ) is added if found)      
z.isparallel    = [1];                             % % Parallel processing over CESL maps within animal {0,1}
xCESL_monoexpfit(0,z);
 
% ==============================================
%  % check: make HTML-file with overlay
% ===============================================
slice=20;
z=[];                                                                                                                                                                                                                                                                       
z.backgroundImg = { 't2.nii' };                                 % % [SELECT] Background/reference image (a single file)                                                                                                                              
z.overlayImg    = { 'R1rho_001.nii' 'R1rho_035.nii' };          % % [SELECT] Image to overlay (multiple files possible)                                                                                                                              
z.outputPath    = fullfile(antcb('getstudypath'),'checks');     % % [SELECT] Outputpath: path to write HTMLfiles and image-folder. Best way: create a new folder "checks" in the study-folder )                                                      
z.outputstring  = 'R1rhoFIT_regT2space';                        % % optional Output string added (suffix) to the HTML-filename and image-directory                                                                                                   
z.slices        = slice;                                        % % SLICE-SELECTION: Use (1.) "n"+NUMBER: number of slices to plot or (2.) a single number, which plots every nth. image                                                             
z.dim           = [1];                                          % % Dimension to plot {1,2,3}: In standard-space this is: {1}transversal,{2}coronal,{3}sagital                                                                                       
z.size          = [400];                                        % % Image size in HTML file (in pixels)                                                                                                                                              
z.grid          = [1];                                          % % Show line grid on top of image {0,1}                                                                                                                                             
z.gridspace     = [20];                                         % % Space between grid lines (in pixels)                                                                                                                                             
z.gridcolor     = [1  0  0];                                    % % Grid color                                                                                                                                                                       
z.cmapB         = '';                                           % % <optional> specify BG-color; otherwise leave empty                                                                                                                               
% z.cmapF         = 'gray';                                     % % <optional> specify FG-color; otherwise leave empty                                                                                                                               
z.cmapF         = 'cbrewer("qual","Set3",120)';                 % % <optional> specify FG-color; otherwise leave empty
z.showFusedIMG  = [0];                                          % % <optional> show the fused image                                                                                                                                                  
z.sliceadjust   = [0];                                          % % intensity adjust slices separately; [0]no; [1]yes                                                                                                                                
xcheckreghtml(0,z);
 
% ==============================================
%%  [12] Get mean over consecutive rho-images
% input:  R1rho_001.nii,R1rho_002.nii,...,R1rho_035.nii
% output: mean_R1rho_001-005.nii, mean_R1rho_006-010.nii,...,mean_R1rho_031-035.nii 
% ===============================================
for i=1:length(mdirs)
    thispa=mdirs{i};
    [fis] = spm_select('FPList',thispa,'^R1rho_.*.nii'); fis=cellstr(fis);
    pnum_idx=pnum(1:length(fis),3);
    stack=sort(repmat([1:35/5]',[5 1]));
    uni_stack=unique(stack);
    for j=1:length(uni_stack)
        ix=find(stack==uni_stack(j));
        a2=[];
        fis_stack={};
        for k=1:length(ix)
            f1=fis{ ix(k)  };
            [ha a]=rgetnii(f1) ;
            a2(:,:,k)=a;
            fis_stack{end+1,1}=f1;
        end
        cprintf('*[0 0 1]', [ '***['  num2str(i) '/' num2str(length(mdirs)) ']'   '\n']);
        disp({'-stack' num2str(j) ']---------------------------' });
        disp(char(fis_stack));
        a3=mean(a2,3);  %average over stack
        f2=fullfile(thispa,[ 'mean_R1rho_'  pnum_idx{ix(1)} '-' pnum_idx{ix(end)}    '.nii'  ]);
        disp(['outfile: ' f2]);
        rsavenii(f2,ha,a3,64);
    end
end
 
% ==============================================
% check: make HTML-file with overlay
% ===============================================
z=[];                                                                                                                                                                                                                                                                       
z.backgroundImg = { 't2.nii' };                                 % % [SELECT] Background/reference image (a single file)                                                                                                                              
z.overlayImg    = {'mean_R1rho_001-005.nii'};                   % % [SELECT] Image to overlay (multiple files possible)                                                                                                                              
z.outputPath    = fullfile(antcb('getstudypath'),'checks');     % % [SELECT] Outputpath: path to write HTMLfiles and image-folder. Best way: create a new folder "checks" in the study-folder )                                                      
z.outputstring  = 'meanR1rho';                                  % % optional Output string added (suffix) to the HTML-filename and image-directory                                                                                                   
z.slices        = slice;                                        % % SLICE-SELECTION: Use (1.) "n"+NUMBER: number of slices to plot or (2.) a single number, which plots every nth. image                                                             
z.dim           = [1];                                          % % Dimension to plot {1,2,3}: In standard-space this is: {1}transversal,{2}coronal,{3}sagital                                                                                       
z.size          = [400];                                        % % Image size in HTML file (in pixels)                                                                                                                                              
z.grid          = [1];                                          % % Show line grid on top of image {0,1}                                                                                                                                             
z.gridspace     = [20];                                         % % Space between grid lines (in pixels)                                                                                                                                             
z.gridcolor     = [1  0  0];                                    % % Grid color                                                                                                                                                                       
z.cmapB         = '';                                           % % <optional> specify BG-color; otherwise leave empty                                                                                                                               
% z.cmapF         = 'gray';                                     % % <optional> specify FG-color; otherwise leave empty                                                                                                                               
z.cmapF         = 'cbrewer("qual","Set3",120)';                 % % <optional> specify FG-color; otherwise leave empty
z.showFusedIMG  = [0];                                          % % <optional> show the fused image                                                                                                                                                  
z.sliceadjust   = [0];                                          % % intensity adjust slices separately; [0]no; [1]yes                                                                                                                                
xcheckreghtml(0,z);
 
% ============================================================================
%%  [13] Make delta R1rho (in percent) for each of the 35 R1rho_-maps
% input: baseline   : mean_R1rho_001-005.nii
%        R1rho_-maps: R1rho_001.nii,R1rho_002.nii,...,R1rho_035.nii
%output: deltaR1rho-maps: deltaR1rho_001.nii,deltaR1rho_002.nii,..., deltaR1rho_035.nii
% =============================================================================
for i=1:length(mdirs)
    cprintf('*[0 0 1]', [ '***['  num2str(i) '/' num2str(length(mdirs)) ']'   '\n']);
    thispa=mdirs{i};
    [fis]    = spm_select('FPList',thispa,'^R1rho_.*.nii'); fis=cellstr(fis);
    [firef]  = spm_select('FPList',thispa,'mean_R1rho_001-005.nii');         %reference
    [hr r]=rgetnii(firef);
    for j=1:length(fis)
        [ha a]=rgetnii(fis{j});
        b=((a-r)./r).*100; % in percent
        [pam fname ext]=fileparts(fis{j});
        f2=fullfile(pam,['delta' fname ext]);
        rsavenii(f2,ha,b,64);
        showinfo2(['file: delta R1rho'],f2);
    end
end
 
% ==============================================
% check: make HTML-file with overlay
% ===============================================
z=[];                                                                                                                                                                                                                                                                       
z.backgroundImg = { 't2.nii' };                              % % [SELECT] Background/reference image (a single file)                                                                                                                              
z.overlayImg    = {'deltaR1rho_001.nii'};                    % % [SELECT] Image to overlay (multiple files possible)                                                                                                                              
z.outputPath    = fullfile(antcb('getstudypath'),'checks');  % % [SELECT] Outputpath: path to write HTMLfiles and image-folder. Best way: create a new folder "checks" in the study-folder )                                                      
z.outputstring  = 'deltaR1rho';                              % % optional Output string added (suffix) to the HTML-filename and image-directory                                                                                                   
z.slices        = slice;                                     % % SLICE-SELECTION: Use (1.) "n"+NUMBER: number of slices to plot or (2.) a single number, which plots every nth. image                                                             
z.dim           = [1];                                       % % Dimension to plot {1,2,3}: In standard-space this is: {1}transversal,{2}coronal,{3}sagital                                                                                       
z.size          = [400];                                     % % Image size in HTML file (in pixels)                                                                                                                                              
z.grid          = [1];                                       % % Show line grid on top of image {0,1}                                                                                                                                             
z.gridspace     = [20];                                      % % Space between grid lines (in pixels)                                                                                                                                             
z.gridcolor     = [1  0  0];                                 % % Grid color                                                                                                                                                                       
z.cmapB         = '';                                        % % <optional> specify BG-color; otherwise leave empty                                                                                                                               
z.cmapF         = 'gray';                                    % % <optional> specify FG-color; otherwise leave empty                                                                                                                               
%z.cmapF         = 'cbrewer("qual","Set3",120)';              % % <optional> specify FG-color; otherwise leave empty
z.cmapF         = 'cbrewer("div","Spectral",30)';              % % <optional> specify FG-color; otherwise leave empty
z.showFusedIMG  = [1];                                       % % <optional> show the fused image                                                                                                                                                  
z.sliceadjust   = [1];                                       % % intensity adjust slices separately; [0]no; [1]yes                                                                                                                                
xcheckreghtml(0,z);
 
 
 
 







%% #################################################
%  pipeline
%  chicken-brain: registration to chicken-atlas (chicken_v5) and regionwise-readout
%  steps: create project, copy T2_TurboRARE-files, run registration, regionwise-readout of Graymatter-image


% ==============================================
%%  [1] make project
% ===============================================
cf;clear
v.study='H:\Daten-2\Imaging\Paul\data1\chickenatlas_test'; %new study for registration
v.nifti='H:\Daten-2\Imaging\Paul\data1\chickenatlas_test\chick_brainT2WI'; %animal folders with NIFTI-t2w
v.atlas='D:\MATLAB\anttemplates\chicken_v5'; %used atlas (chickenAtlas)
 
% mkdir(v.study)
% study-folder is already created, this script is saved in the study-folder
cd(v.study);
makeproject('projectname',fullfile(pwd,'proj.m'),'wa_refpath',v.atlas); %make new project
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"
 
% ==============================================
%%  [2] copy t2w-NIFTIS to study-dat-folder
% ===============================================
fisraw=cellstr(spm_select('FPlistRec',v.nifti,'.*.nii'));%get FP-list of 'T2_TurboRARE.nii' from all animals
for i=1:length(fisraw)
   % animal=['z_' pnum(i,3)]; % use new animal-name
    [q,~]=fileparts(fisraw{i});%or use orig-animalName
    [~,animal]=fileparts(q);
    f1=fisraw{i};
    
    mdir=fullfile(v.study,'dat',animal); %make ANIMAL-DIR
    mkdir(mdir);
    
    fo1=fullfile(mdir, 't2.nii'  ); %make copy of 'T2_TurboRARE.nii as 't2.nii' 
    copyfile(f1,fo1,'f');
    showinfo2('file:',mdir);
end
 
antcb('update');%ipdate ANTx-listbox
 
% ===============================================
%%  [3] set parameters for config
% ===============================================
% Preorientation is defined only once for a single animal using
% "Examine Orientation via HTML File" in the ANTx Animal Listbox.
antcb('setpreorientation',5); %set preorientation 
antcb('update');
 
% ===============================================
%%  [4] select animals and run registration
% ===============================================
%% FIRST; SELECT ANIMALS; EXAMPLES BELOW
% mdirs=4 ; %select only animal with index 4
% mdirs=[ 6,9,14, 16,17,18 ]; %select list of animals
% mdirs=1:length(fisraw);%select all animals from variable
% mdirs=antcb('getallsubjects'); %use all animals, same as mdirs='all'
% mdirs=antcb('getsubjects');    %used selected animals from ANTx Animal Listbox.
 mdirs='all'
 
antcb('sel',mdirs);%select animals
xwarp3('batch','task',[1:4],'autoreg',1,'parfor',0);

%% =====================================================                                                                                                                                                                        
%% [5] sanity check: overlay of atlas onto t2.nii in standard-space                                                                                                                                                                              
%% =====================================================                                                                                                                                                                        
z=[];                                                                                                                                                                                                                           
z.backgroundImg = 'x_t2.nii';                                                                % % [SELECT] Background/reference image (a single file)                                                                        
z.overlayImg    = 'ANO.nii';                                                                 % % [SELECT] Image to overlay (multiple files possible)                                                                        
z.outputPath    = '';     % % [SELECT] Outputpath: path to write HTMLfiles and image-folder. Best way: create a new folder "checks" in the study-folder )
z.outputstring  = '';                                                                            % % optional Output string added (suffix) to the HTML-filename and image-directory                                             
z.slices        = '5 30 30';                                                                           % % SLICE-SELECTION: Use (1.) "n"+NUMBER: number of slices to plot or (2.) a single number, which plots every nth. image       
z.dim           = [2];                                                                           % % Dimension to plot {1,2,3}: In standard-space this is: {1}transversal,{2}coronal,{3}sagital                                 
z.size          = [300];                                                                         % % Image size in HTML file (in pixels)                                                                                        
z.grid          = [1];                                                                           % % Show line grid on top of image {0,1}                                                                                       
z.gridspace     = [20];                                                                          % % Space between grid lines (in pixels)                                                                                       
z.gridcolor     = [1  1 1];                                                                     % % Grid color                                                                                                                 
z.plots         = [1  1  1];                                                                     % % images to plot [toggleImg BGimg FGimg], example [1 1 1] plot all three                                                     
z.cmapB         = 'gray';                                                                        % % <optional> specify BG-color; otherwise leave empty                                                                         
z.cmapF         = 'distinguishable_colors(100,{"w","k"})';  %'cardiac.lut';                                                                 % % <optional> specify FG-color; otherwise leave empty                                                                         
z.showFusedIMG  = [1];                                                                           % % <optional> show the fused image                                                                                            
z.sliceadjust   = [1];                                                                           % % intensity adjust slices separately; [0]no; [1]yes                                                                          
xcheckreghtml(0,z);   
 
% =============================================================================================================
%% [6] Get region-wise readout
%% Load the gray matter image in native space (c1t2.nii) and extract mean values for each region
%% (combined across hemispheres). Results are saved as Excel file in the study's 'results' folder.
% ==============================================================================================================
antcb('sel',1); % region-wise readout for 1st animal only
% antcb('sel','all'); %region-wise readout for all animals 

z=[];                                                                                                                                                                              
z.files        = { 'c1t2.nii' };     % % files used for calculation                                                                                                                
z.masks        = '';                 % % <optional> corresponding maskfiles (order is irrelevant)or mask from templates folder                                                     
z.atlasOS      = '';                 % % The atlas in "other space". IMPORTANT ONLY IF "SPACE"-PARAMER IS SET TO "other">                                                          
z.hemimaskOS   = '';                 % % The hemispher mask in "other space". IMPORTANT ONLY IF "SPACE"-PARAMER IS SET TO "other">                                                 
z.atlas        = 'ANO.nii';          % % select atlas here (default: ANO.nii), atlas has to be the standard space atlas                                                            
z.space        = 'native';           % % use images from "standard","native" or "other" space                                                                                      
z.hemisphere   = 'both';             % % hemisphere used: "left","right","both" (united)  or "seperate" (left and right separated)                                                 
z.threshold    = '';                 % % lower intensity threshold value (values >=threshold will be excluded); leave field empty when using a mask                                
z.fileNameOut  = 'regwise_GM_native_both';                 % % <optional> specific name of the output-file. EMPTY FIELD: use timestamp+paramter for file name                                            
z.format       = '.xlsx';            % % select output-format: default: ".xlsx"; other formats: ".mat" ".csv" ".csv|tab" "csv|space"  "csv|bar"  ".txt|tab" ".txt|space",".txt|bar"
xgetlabels4(0,z);  

%% #################################################
% REGIONWISE READOUT
% get anatomical labels using atlas_kim_umba_v2 for a already registered animals

%% ==============================================
%% get anatomical labels using atlas_kim_umba_v2 for a already registered animals 
%% to the mouse_Allen2017HikishimaLR-atlas
%  NOTES:
% - anamals are already registered to 'mouse_Allen2017HikishimaLR'
% - please rename the  NIFTI and XLSX-files of atlas_kim_umba_v2, otherwise there will be
%    conflicts with the underlying atlas (see [2])
%    so from atlas_kim_umba_v2 rename: 
%                  'ANO.nii'  to for instance 'ANO_kim_umba.nii'
%                  'ANO.xlsx' to for instance 'ANO_kim_umba.xls' (use identical names for nifti and xlsx)
%                ..this will be shown below ..
% ___
% source: 		F:\generate_anttemplates\kim_umba_v2_mouse\b3_check_getAnatomLbels_fromRegisteredABA.m
%% ===============================================

%% ====[1] open study-project ===========================================
pastudy='F:\data5\nogui'  ;%current study: animals are already registerd to ABA-atlas
cd(pastudy)
antcb('load',fullfile(pwd,'proj.m')); % LOAD A PROJECT-FILE "proj.m"

%% ===[2] copy and rename atlas_kim_umba_v2 NIFTI- and xlsx-files=====================
pa_source ='F:\anttemplates\mouse_kim_umba_v2';  %path of template of "mouse_kim_umba_v2"
pa_atlas  =fullfile(pastudy,'atlas_kim_umba_v2');
mkdir(pa_atlas); %make folder in study folder

%IMPORTANT: copy and rename (Important!) mouse_kim_umba_v2 atlas (.nii and .xlsx-file)
% from template folder to 'atlas_kim_umba_v2' in the current study folder
Fsource_nii =fullfile(pa_source ,'ANO.nii' );
Fatlas_nii  =fullfile(pa_atlas  ,'ANO_kim_umba.nii' );
copyfile(Fsource_nii,Fatlas_nii,'f');

Fsource_xlsx =fullfile(pa_source ,'ANO.xlsx' );
Fatlas_xlsx  =fullfile(pa_atlas  ,'ANO_kim_umba.xlsx' );
copyfile(Fsource_xlsx,Fatlas_xlsx,'f');

%% ===[3] select animals for atlas-readout =======================================
antcb('selectdirs',[1] ); %select animals: for instance the first-animal

% ==============================================
%%  [4] get anatomical labels using mouse_kim_umba_v2-atlas
% ===============================================
z=[];                                                                                                                                                                                                                     
z.files        = { 'x_t2.nii' };                                            % % files used for calculation                                                                                                                
z.masks        = '';                                                        % % <optional> corresponding maskfiles (order is irrelevant)or mask from templates folder                                                     
z.atlasOS      = '';                                                        % % The atlas in "other space". IMPORTANT ONLY IF "SPACE"-PARAMER IS SET TO "other">                                                          
z.hemimaskOS   = '';                                                        % % The hemispher mask in "other space". IMPORTANT ONLY IF "SPACE"-PARAMER IS SET TO "other">                                                 
z.atlas        = Fatlas_nii;                           % % select atlas here (default: ANO.nii), atlas has to be the standard space atlas                                                            
z.space        = 'standard';                                                % % use images from "standard","native" or "other" space                                                                                      
z.hemisphere   = 'both';                                                    % % hemisphere used: "left","right","both" (united)  or "seperate" (left and right separated)                                                 
z.threshold    = '';                                                        % % lower intensity threshold value (values >=threshold will be excluded); leave field empty when using a mask                                
z.fileNameOut  = 'atlas_kim_umba_standardspace';                                  % % <optional> specific name of the output-file. EMPTY FIELD: use timestamp+paramter for file name                                            
z.format       = '.xlsx';                                                   % % select output-format: default: ".xlsx"; other formats: ".mat" ".csv" ".csv|tab" "csv|space"  "csv|bar"  ".txt|tab" ".txt|space",".txt|bar"
xgetlabels4(0,z);                                                                                                                                                                                                         
                  



  
%% #################################################
% PLOTS
% make BAR-plots


%% ==============================================
%%   MAKE  BAR plot with two bars
%% ===============================================
    sv1=[0.64707	0.48621	0.65033	0.56647	0.47039	0.67617	0.57054	0.58982	0.58403	0.62046	0.38555	0.53189	0.63364	0.66875	0.53838	0.60498];
    sv2=[0.49076	0.19057	0.59410	0.39741	0.21747	0.62395	0.41552	0.31199	0.23766	0.21318	0.28261	0.25095	0.40325	0.47402	0.34691	0.29935];

    p=struct();
    p.xs      =.48  ; %bar-width/extend in x-direction; default: .48
    p.sdalpha =[.5] ; %bar-transparency [0-1]
    p.mecol   =[0 0 0]; % mean-linecolor; default: [0 0 0]
    p.mewidth =2;       % mean-linewidth; default: 2
    p.sfacecol=repmat([0.7],[1 3]); %single dots facecolor, default [.7 .7 .7]
    p.sedgecol=repmat([0],[1 3]);   %single dots edgecolor, default [0 0 0]
    p.smarkersize=3;  %single dots , markersize, default: 3
    p.sstackbottom=0; %single dots, stack in background/below bars; default: [0]
    p.sjitter=1;      %single dots, jitter dots horizontally, small value.. small jitter, default: [1]

    fg;
    p.sdcol=[0 0 1];
    plot_mesdsc(1, [],[],sv1,p);
    p.sdcol=[1 0 0];
    plot_mesdsc(2, [],[],sv2,p);

%% ==============================================
%%   MAKE BARPLOT AND LEGEND ANS SAVE BOTH AS PNG-FILES
%% ===============================================
    sv1=[0.64707	0.48621	0.65033	0.56647	0.47039	0.67617	0.57054	0.58982	0.58403	0.62046	0.38555	0.53189	0.63364	0.66875	0.53838	0.60498];
    sv2=[0.49076	0.19057	0.59410	0.39741	0.21747	0.62395	0.41552	0.31199	0.23766	0.21318	0.28261	0.25095	0.40325	0.47402	0.34691	0.29935];

    p=struct();
    p.xs      =.48  ; %bar-width/extend in x-direction; default: .48
    p.sdalpha =[.5] ; %bar-transparency [0-1]
    p.mecol   =[0 0 0]; % mean-linecolor; default: [0 0 0]
    p.mewidth =2;       % mean-linewidth; default: 2
    p.sfacecol=repmat([0.7],[1 3]); %single dots facecolor, default [.7 .7 .7]
    p.sedgecol=repmat([0],[1 3]);   %single dots edgecolor, default [0 0 0]
    p.smarkersize=3;  %single dots , markersize, default: 3
    p.sstackbottom=0; %single dots, stack in background/below bars; default: [0]
    p.sjitter=1;      %single dots, jitter dots horizontally, small value.. small jitter, default: [1]

    fg;
    p.sdcol=[0 0 1];
    plot_mesdsc(1, [],[],sv1,p);
    p.sdcol=[1 0 0];
    plot_mesdsc(2, [],[],sv2,p);

    set(gcf,'Units','centimeters');
    set(gcf,'Position',[5 5 4 8]);   % [left bottom width height]
    set(gca,'fontname','arial','fontsize',12);
    set(gca,'xticklabels',[]);
    xlim([0.45 2.45])

    % SAVE BARPLOT AS PNG-FILE WITH 600dpi, DO NOT CROP
    savePNG('test.png','saveres',600,'crop',0)

    % MAKE LEGEND AND SAVE AS SEPARATE PNG-FILE
    le=plot_mesdsc('legend',struct('string',{{'blue','red'}},'Orientation','vertical','fontname','arial','fontsize',12));
    savePNG('test_legend.png','saveres',600,'crop',0)% SAVE legend AS PNG, WITH 600dpi, DO NOT CROP


%% #################################################
% PLOTS
% make SLICE-plots/save as PNG-file
%% ==========================================================================================
%%  single image
%% ==========================================================================================
%  show AVGT as coronar slices (2nd dim)
f2=fullfile(pwd,'AVGT.nii')
slice2png(f2,'dim',2,'showonly',1);

% sliced along dim-2, 8 eqzidistant slices displayed in 1 row ..saved as 'AVGT.png'
slice2png(f2,'dim',2,'nslices',8,'sb',[1 nan]);

% or use explizit slice-numbers (100,120,150,170) --> only shown, not saved
slice2png(f2,'sb',[1 nan],'dim',2,'slice',[100 120 150 170],'showonly',1)

% or use slices based on mm-unit --> display slices with -5mm,-2.01mm,0mm,0.5mm
slice2png(f2,'sb',[1 nan],'dim',2,'slicemm',[-5 -2.01 0 0.5],'showonly',1)
% more plots in more contrained mm-block (20 slices within -1mm and 0mm)
slice2png(f2,'sb',[nan nan],'dim',2,'slicemm',[linspace(-1,0,20)],'showonly',1)

%% ==========================================================================================
%%  using pseudocolor for large dynamic ranges as in the Allen brain atlas (ABA)
%% ==========================================================================================
%% only pseudocolorized ABA with contour:
f1=fullfile(pwd,'ANO.nii');
slice2png({f1},'alpha',[0.5],'sb',[ 2 nan],'dim',2,'nslices',8,'showonly',1,'cbarvisible',[0 0],'contour',{1,{'color','k','linewidth',.1,'levels',5}},'pcolor',[1]);

%% AVGT with overlay of pseudocolorized ABA:
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'ANO.nii');
slice2png({f1,f2},'alpha',[1 .6 ],'sb',[ 2 nan],'dim',2,'nslices',8,'showonly',1,'cbarvisible',[0 0],'brighter',1,'pcolor',[2]);

%% AVGT with overlay of pseudocolorized ABA with contour:
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'ANO.nii');
slice2png({f1,f2},'alpha',[1 0.6],'sb',[ 2 nan],'dim',2,'nslices',8,'showonly',1,'cbarvisible',[0 0],'contour',{2,{'color','k','linewidth',.1,'levels',5}},'brighter',1,'pcolor',[2]);


%% ==========================================================================================
%%  overlay
%% ==========================================================================================
f1=fullfile(pwd,'AVGT.nii')
f2=fullfile(pwd,'ANO.nii')
ff={f1;f2};
slice2png(ff,'clims',[nan nan; 0 1000],'dim',2);

%overlay, atlas is semitransparent, 1-column-layout, dim-2 is sliced, 5 slices, cbar of atlas is show, image is saved with 100DPI-resolution
slice2png(ff,'clims',[0 200; 0 1000],'alpha',[1 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cbarvisible',[0 1],'res',100)

%as above but displayed (not saved)
slice2png(ff,'clims',[0 200; 0 1000],'alpha',[1 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cbarvisible',[0 1],'showonly',1)

%automatic layout of 10 slices, with additional title and auto-message
slice2png(ff(1:2),'clims',[0 200; 0 1000],'alpha',[1 .7],'sb',[nan nan],'dim',2,'nslices',10,'cbarvisible',[1 1],'showonly',0,'title',{pwd},'titlefs',9,'msg',1,'show',1)

%as above but with specific message
slice2png(ff(1:2),'clims',[0 200; 0 1000],'alpha',[1 .7],'sb',[nan nan],'dim',2,'nslices',10,'cbarvisible',[1 1],'showonly',0,'title',{pwd},'titlefs',9,'msg',{'kohl','kopf'},'show',1)

%as above but with explitic name for PNG-file
slice2png(ff(1:2),'clims',[0 200; 0 1000],'alpha',[1 .7],'dim',2,'savename','dum.png')

% no transparency, black background, white text
slice2png(ff(1:2),'clims',[0 200; 0 1000],'alpha',[1 .7],'dim',2,'bgcol','k','fgcol','w','bgtransp',0)

% other colormap
slice2png(ff,'clims',[0 200; 0 1000],'alpha',[1 .5],'sb',[ 2 nan],'dim',2,'nslices',6,'cbarvisible',[0 1],'showonly',1,'cmap',{'gray','jet'})

%% ==========================================================================================
%%   DISPLAY MASKLESION IN  STANDARD SPACE
%% ==========================================================================================
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'x_masklesion.nii');

slice2png({f1,f2},'showonly',1); %sagittal, only shown           
slice2png({f1,f2},'dim',2,'showonly',1); %coronar view

% with contout and specific cmpas---see getCMAP('showmaps');
slice2png({f1,f2},'dim',2,'showonly',1,'cmap',{'gray','isoFuchsia'},'contour',{2}); % other cmaps
% specific cmpas---see getCMAP('showmaps');
slice2png({f1,f2},'dim',2,'showonly',1,'cmap',{'gray','Greens'});     % other cmaps

% contour only with masklesion
slice2png({f1,f2},'dim',2,'showonly',1,'cmap',{'gray','isoFuchsia'},'contour',{2,{};1 {}},'alpha',[0 1]);


%% ==============================================
%%   add contour for masklesion
%% ===============================================
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'x_masklesion.nii');
%add contour for masklesion
slice2png({f1,f2},'dim',2,'showonly',1,'contour',{2}); %coronar view
%add red contour 
slice2png({f1,f2},'dim',2,'showonly',1,'contour',{2,{'color','r','linewidth',1}}); %coronar view


%% ==========================================================================================
%% 3 IMAGES: add mask-lesion contour on top of ANO
%% ==========================================================================================
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'ANO.nii');
f3=fullfile(pwd,'x_masklesion.nii')

ff={f1;f2; f3};
slice2png(ff,'clims',[nan nan;nan 1000; nan nan],'alpha',[1 .6 .1],'sb',[ 3 nan],...
    'dim',2,'nslices',10,'cmap',{'gray', 'parula', 'isoFuchsia'},'showonly',1,...
    'cbarvisible',[0 0 0],'contour',{3,{'color','r','linewidth',1}})

%% ====[same in native space]===========================================
f1=fullfile(pwd,'t2.nii');
f2=fullfile(pwd,'ix_ANO.nii');
f3=fullfile(pwd,'masklesion.nii')

ff={f1;f2; f3};
slice2png(ff,'clims',[nan nan;nan 1000; nan nan],'alpha',[1 .6 .1],'sb',[ 3 nan],...
    'dim',1,'nslices',10,'cmap',{'gray', 'parula', 'isoFuchsia'},'showonly',1,...
    'cbarvisible',[0 0 0],'contour',{3,{'color','r','linewidth',1}},'brighter',10)


%% ====[AVGT as contour to check registration ]===========================================
f1=fullfile(pwd,'x_t2.nii');
f2=fullfile(pwd,'AVGT.nii');
slice2png({f1,f2},'alpha',[1 0 ],'sb',[ 2 nan],'dim',2,'nslices',8,'showonly',1,'cbarvisible',[0 0],'contour',{2,{'color','y','linewidth',.1,'levels',5}},'brighter',1);

%% ====[ANO as contour to check registration ]===========================================
f1=fullfile(pwd,'x_t2.nii');
f2=fullfile(pwd,'ANO.nii');
slice2png({f1,f2},'alpha',[1 0 ],'sb',[ 2 nan],'dim',2,'nslices',8,'showonly',1,'cbarvisible',[0 0],'contour',{2,{'color','y','linewidth',.1,'levels',5}},'brighter',1);


%% ====[gray matter  as contour ]===========================================
f1=fullfile(pwd,'t2.nii');
f2=fullfile(pwd,'c1t2.nii');
slice2png({f1,f2},'alpha',[1 0 ],'sb',[ 1 nan],'dim',1,'nslices',5,'showonly',1,'cbarvisible',[0 0],'contour',{1,{'color','y','linewidth',.1,'levels',3}},'brighter',1);


%% ====[gray matter as contour and masklesion]===========================================
f1=fullfile(pwd,'t2.nii');
f2=fullfile(pwd,'c1t2.nii');
f3=fullfile(pwd,'masklesion.nii')

ff={f1;f2; f3};
slice2png(ff,'alpha',[1 0 .2],'sb',[ 3 nan], 'dim',1,'nslices',10,'cmap',{'gray', 'parula', 'isoFuchsia'},'showonly',1, 'cbarvisible',[0 0 0],'contour',{2,{'color','y','linewidth',.1,'levels',1}},'brighter',1)


%% ====[gray and white matter as contour ]===========================================
f1=fullfile(pwd,'t2.nii');
f2=fullfile(pwd,'c1t2.nii');
f3=fullfile(pwd,'c2t2.nii');
ff={f1;f2; f3};
slice2png(ff,'alpha',[1 0 0],'sb',[ 3 nan], 'dim',1,'nslices',10,'showonly',1,'cbarvisible',[0 0 0],'contour',{2,{'color','y','linewidth',.1,'levels',1}; 3,{'color','r','linewidth',.1,'levels',1}},'brighter',1);

%% ==========================================================================================
%%    NATIVE SPACE
%% ==========================================================================================
 % using NIFTI in native space, assume no mask is available, using implicit mask via Otsu-method
 f1=fullfile(pwd,'t2.nii');
 f2=fullfile(pwd,'ix_ANO.nii');
 
 % less compact view because no implicit mask is used
 slice2png({f1 f2},'clims',[nan nan; 0 1000],'alpha',[1 .7],'sb',[4 nan],'dim',1,'nslices',16,'usemask',0,'bgtransp',1,'usemaskotsu',0)
 
 % more compact view because implicit mask is used
 slice2png({f1 f2},'clims',[nan nan; 0 1000],'alpha',[1 .7],'sb',[4 nan],'dim',1,'nslices',16,'usemask',0,'bgtransp',1)
 
 
 %% -  --plot tissue compartments
 f1=fullfile(pwd,'t2.nii');
f2=fullfile(pwd,'c1t2.nii');
f3=fullfile(pwd,'c2t2.nii');
f4=fullfile(pwd,'c3t2.nii');
ff={f1;f2;f3;f4};
slice2png(ff,'clims',[nan nan],'showonly',1,'dim',1,'cmap',{'gray','isoRed','isoBlue','isoGreen'},'alpha',[1 .3 .3 .3],'cbarvisible',[0 0 0 0])
%same but with increaded brightness
slice2png(ff,'clims',[nan nan],'showonly',1,'dim',1,'cmap',{'gray','isoRed','isoBlue','isoGreen'},'alpha',[1 .3 .3 .3],'cbarvisible',[0 0 0 0],'brighter',10)



 %% ==========================================================================================
 %% overlay with Jacobian
 %% ==========================================================================================

f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'JD.nii');
ff={f1;f2};

%overlay, JD is semitransparent, 1-column-layout, dim-2 is sliced,5 slices, only shown (not saved) 
slice2png(ff,'clims',[0 200; 0.5 1.5],'alpha',[1 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray','jet'},'showonly',1)

%as above, but for JD only values above 1.0 are shown (see thresh)
slice2png(ff,'clims',[0 200; 0.5 1.5],'alpha',[1 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray','jet'},'showonly',1,'thresh',[nan nan; 1 nan])

%as above, but for JD only values below 0.5 are shown (see thresh)
slice2png(ff,'clims',[0 200; 0.5 1.5],'alpha',[1 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray','jet'},'showonly',1,'thresh',[nan nan; nan 0.5])

%as above, but for JD only values in the range 0.8 and 1.2 are shown (see thresh)
slice2png(ff,'clims',[0 200; 0.5 1.5],'alpha',[1 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray','jet'},'showonly',1,'thresh',[nan nan; 0.8 1.2])

%% ==========================================================================================
%% USING 2 IMAGES: THRESHOLD INTENSITY MAPS
%% ==========================================================================================
%  for JD only values above 1.0 are shown (see thresh)
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'JD.nii');
ff={f1;f2};
slice2png(ff,'clims',[0 200; 0.5 1.5],'alpha',[1 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray','hot'},'showonly',1,'thresh',[nan nan; 1 nan])

%% ===============================================
%% USING 3 IMAGES: THRESHOLD INTENSITY MAPS  (as a workaround we use 'JD.nii' twice)
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'JD.nii');
ff={f1;f2; f2};
slice2png(ff,'clims',[0 200; 0.5 1.5; 0.5 1.5],'alpha',[1 .5 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray','hot', 'cool'},'showonly',1,'thresh',[nan nan; 1 nan; nan 0.5])

%as above but here we use the same 'clims' as for the 'thresh'
slice2png(ff,'clims',[0 200; 1 nan; nan 0.5],'alpha',[1 .5 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray','hot', 'winter'},'showonly',1,'thresh',[nan nan; 1 nan; nan 0.5])


%% ==========================================================================================
%% USING 3 IMAGES: THRESHOLD INTENSITY MAP 
%% ==========================================================================================
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'x_masklesion.nii')
f3=fullfile(pwd,'JD.nii');
ff={f1;f2; f3};
slice2png(ff,'clims',[0 200;nan nan; 0.5 1.5],'alpha',[1 .5 .5],'sb',[ 2 nan],'dim',2,'nslices',6,'cmap',{'gray','isoLime', 'RdYlBu_flip'},'showonly',1)

% save with black background
slice2png(ff,'clims',[0 200;nan nan; 0.5 1.5],'alpha',[1 .5 .5],'sb',[ 2 nan],'dim',2,'nslices',6,'cmap',{'gray','isoLime', 'RdYlBu_flip'},'showonly',0,'bgcol','k','bgtransp',0)



%% ==========================================================================================
%% USING 4 IMAGES: THRESHOLD INTENSITY MAPS  (as a workaround we use 'JD.nii' 2 times)
%% ==========================================================================================
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'x_masklesion.nii')
f3=fullfile(pwd,'JD.nii');
ff={f1;f2; f3; f3};
slice2png(ff,'clims',[nan nan;nan nan; 1 nan; nan 0.5],'alpha',[1 .5 .5 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray', 'isoLime','Oranges', 'Blues_flip'},'showonly',1,'thresh',[nan nan;nan nan; 1 nan; nan 0.5])

% show specific colorbars only
slice2png(ff,'clims',[nan nan;nan nan; 1 nan; nan 0.5],'alpha',[1 .5 .5 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray', 'isoLime','Oranges', 'Blues_flip'},'showonly',1,'thresh',[nan nan;nan nan; 1 nan; nan 0.5],'cbarvisible',[0 0 1 1])

% other cmaps
slice2png(ff,'clims',[nan nan;nan nan; 1 nan; nan 0.5],'alpha',[1 .5 .5 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cmap',{'gray', 'isoLime','isoRed', 'isoBlue'},'showonly',1,'thresh',[nan nan;nan nan; 1 nan; nan 0.5],'cbarvisible',[0 0 1 1])


%% ==========================================================================================
%%  overlay atlas  and color specic IDs
%% ==========================================================================================
f1=fullfile(pwd,'AVGT.nii')
f2=fullfile(pwd,'ANO.nii')
ff={f1;f2};
slice2png(ff,'clims',[nan nan; 0 1000],'dim',2);

%overlay, atlas is semitransparent, 1-column-layout, dim-2 is sliced, 5 slices, cbar of atlas is show, image is saved with 100DPI-resolution
slice2png(ff,'clims',[0 200],'alpha',[1 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cbarvisible',[0 1],'res',100,'keepvalue',{2,[ 672   ]} ,'showonly',1,'cmap',{'gray','isoRed'})

% more ids
slice2png(ff,'clims',[0 200],'alpha',[1 .5],'sb',[ 1 nan],'dim',2,'nslices',5,'cbarvisible',[0 1],'res',100,'keepvalue',{2,[ 201 672 500 733 1047 1070  ]},'showonly',1,'cmap',{'gray','jet'})

%% ==========================================================================================
%%  overlay atlas  and color specic IDs  with specific colors
%% ==========================================================================================
f1=fullfile(pwd,'AVGT.nii')
f2=fullfile(pwd,'ANO.nii')
ff={f1;f2;f2;f2};

keepvalue={2,[672 500 733] ;...
    3 [ 1047 ]; ....
    4,[  1020  ]}
slice2png(ff,'clims',[0 200],'alpha',[1 .5 .5 .5 ],'sb',[ 2 nan],'dim',2,'nslices',10,'cbarvisible',[0 1],'keepvalue',keepvalue,'showonly',1,'cmap',{'gray','isoRed'  'isoBlue' 'isoYellow'})


%adjustment of colorbar
keepvalue={2,[672] ;...
    3 [ 1047 ]; ....
    4,[  1020  ]}
slice2png(ff,'clims',[0 200],'alpha',[1 .5 .5 .5 ],'sb',[ 2 nan],'dim',2,'nslices',10,'cbarvisible',[0 1],'keepvalue',keepvalue,'showonly',1,'cmap',{'gray','isoRed'  'isoBlue' 'isoYellow'},'cbarpos',[nan nan 0.02 .02])

%% ==========================================================================================
%%  show left or right hemisphere only
%% ==========================================================================================
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'ANO.nii');
f3=fullfile(pwd,'x_masklesion.nii')
mask=fullfile(pwd,'AVGThemi.nii');
ff={f1;f2; f3};

% left hemisphere
slice2png(ff,'clims',[nan nan;nan 1000; nan nan],'alpha',[1 .6 .1],'sb',[ 3 nan],...
    'dim',2,'nslices',10,'cmap',{'gray', 'parula', 'isoFuchsia'},'showonly',1,...
    'cbarvisible',[0 0 0],'contour',{3,{'color','r','linewidth',1}},'mask',mask,'maskvalue',1);
% right hemisphere
slice2png(ff,'clims',[nan nan;nan 1000; nan nan],'alpha',[1 .6 .1],'sb',[ 3 nan],...
    'dim',2,'nslices',10,'cmap',{'gray', 'parula', 'isoFuchsia'},'showonly',1,...
    'cbarvisible',[0 0 0],'contour',{3,{'color','r','linewidth',1}},'mask',mask,'maskvalue',2);

% ==============================================
%%   show first 400 regions of the ABA-atlas 
% ===============================================
f1=fullfile(pwd,'AVGT.nii');
f2=fullfile(pwd,'ANO.nii');
mask=fullfile(pwd,'ANO.nii');
ff={f1;f2};
slice2png(ff,'clims',[nan nan;nan 1000],'alpha',[1 0],'sb',[ 4 nan],...
    'dim',2,'nslices',20,'cmap',{'gray', 'parula'},'showonly',1,...
    'cbarvisible',[0 0],'mask',mask,'maskvalue',[ 1:1400 ]);


%% #################################################
% HTML
% create simple HTML-file with PNG

% ================================================================================
%%   make HTML-file ..recursively find all 'mask_rs.png'-images and embed in HTML-file 
% ================================================================================
pa_png='X:\Imaging\retune\data\';
flt='mask_rs.png';
png=spm_select('FPListRec',pa_png,flt); png=cellstr(png); %find png-names
filehtml='H:\Daten-2\Imaging\retune\dataset1\checks\f1_QA_mouse_RSmasks.html'; %HTML-filename
fid = fopen(filehtml,'w');
fprintf(fid,'<html><body>\n');
for i = 1:numel(png)
    file = png{i};
    tok = regexp(file,'(rs_\d+)','tokens');
    subj = tok{1}{1}; %obtain animal-name (starting with 'rs_')
    fprintf(fid,'<b>%s</b><br>%s<br>',subj,file); % html: add animalName and filename
    fprintf(fid,'<img src="%s" height=200><br><br>\n',file);%html: add PNG
end
fprintf(fid,'</body></html>');
fclose(fid);
showinfo2([' html-file'],filehtml);

% ================================================================================
%%   make HTML-file, find all 'coreg2.jpg' make 3 plots in one row 
% ================================================================================
clear
study=antcb('getstudypath');
pa_img=fullfile(study,'dat');
flt='coreg2.jpg';
png=spm_select('FPListRec',pa_img,flt); png=cellstr(png);
png(regexpi2(png,'summary'))=[]; %remove subdir-pngs
paout=fullfile(study,'check');
if exist(paout)~=7;     mkdir(paout); end
filehtml=fullfile(paout,'registration3.html');
nimginrow = 3;   % <-- number of images per row
imgheight = 400;
fid = fopen(filehtml,'w');
fprintf(fid,'<html><body>\n');
fprintf(fid,'<table border="0" cellspacing="20">\n');
for i = 1:numel(png)
    if mod(i-1,nimginrow)==0 % start new row
        fprintf(fid,'<tr>\n');
    end
    file = png{i};
    parts = strsplit(file,filesep);
    subj  = parts{end-1};
    disp(subj);
    fprintf(fid,'<td align="center" valign="top">\n');
    fprintf(fid, '<b style="font-size:12px; color:blue; font-family:Arial;">%s</b><br>\n', ['['  pnum(i,3) ' ] ' subj]);
    fprintf(fid,'<img src="%s" height="%d"><br>\n',file,imgheight);
    fprintf(fid,'</td>\n');
    if mod(i,nimginrow)==0 || i==numel(png)    % close row
        fprintf(fid,'</tr>\n');
    end
end
fprintf(fid,'</table>\n');
fprintf(fid,'</body></html>');
fclose(fid);
showinfo2('html-file',filehtml);

%% #################################################
% HTML
% make overlay, contour-plot of ANO onto x_t2.nii for all animals, create HTML-file

% ==============================================
%% part-1: make images: contour of registration
% ===============================================
clear
study=antcb('getstudypath');
pa_dat=fullfile(study,'dat');
flt='x_t2.nii';
img=spm_select('FPListRec',pa_dat,flt); img=cellstr(img); %find png-names
ovl=fullfile(study,'templates','ANO.nii');
% ovl=fullfile(study,'templates','AVGThemi.nii')
for i=1:length(img)
    f1=img{i};
    f2=ovl;
    files={f1 f2};
    % ---[1] MAKE PLLOT WITH SLICES
    r=[];
    r.alpha         =  [1  -1];
    r.blobthresh    =  [];
    r.cbarvisible   =  [0  0 ];
    r.cblabel       =  '';
    r.clim          =  [ inf inf nan nan  ]; % [percentile-min percentile-max 1st image] [min max 2nd image]
    r.cmap          =  { 'gray' 	'isoRed' };
    r.mbarlabel     =  { '' 	'' };
    r.mcbardecimals =  [1];
    r.mcbarfs       =  [1];
    r.mcbarticks    =  [2];
    r.mlabelfs      =  [1];
    r.mroco         =  [2  NaN]; %two rows with plots
    r.msliceidx     =  'n20,4,4'; % obtain 20 equidist. plot, remove first and last 4 plots ->16 plots
    r.panel         =  [2];
    r.saveas        =  '';
    r.thresh        =  [        NaN        NaN;   NaN        NaN  ];
    r.visible       =  [1  1];
    r.hide   =1; %hide image
    orthoslice(files,r);
    % =======save image========================================
    pas=fileparts(f1);
    imgName='contour_reg.png';
    fo4=fullfile(pas,imgName);
    q= orthoslice('post','saveas',fo4,'dosave',1,'bgtransp',1,'crop',1);
end
% ==============================================
%% part-2: make HTML-file
% ===============================================
mdirs=antcb('getallsubjects');
paout=fullfile(study,'check');
if exist(paout)~=7;     mkdir(paout); end
filehtml=fullfile(paout,'registration1.html');
nimginrow = 2;   % <-- number of images per row
imgheight = 230;
fid = fopen(filehtml,'w');
fprintf(fid,'<html><body>\n');
fprintf(fid,'<table border="0" cellspacing="10">\n');
for i = 1:length(mdirs)
    if mod(i-1,nimginrow)==0 % start new row
        fprintf(fid,'<tr>\n');
    end
    file = fullfile(mdirs{i}, imgName);
    parts = strsplit(file,filesep);
    subj  = parts{end-1};
    fprintf(fid,'<td align="left" valign="top">\n');
    fprintf(fid, '<b style="font-size:12px; color:blue; font-family:Arial;">%s</b><br>\n', ['['  pnum(i,3) ' ] ' subj]);
    if exist(file)==2
        fprintf(fid,'<img src="%s" height="%d"><br>\n',file,imgheight);
    else
        fprintf(fid,...
            ['<div style="' 'width:600px;height:%dpx;border:2px dashed gray;' ...
            'display:flex;align-items:center;justify-content:center;color:red;font-family:Arial;' ...
            'font-size:16px;">MISSING</div><br>\n'],...
            50);
    end
    fprintf(fid,'</td>\n');
    if mod(i,nimginrow)==0 || i==numel(mdirs)    % close row
        fprintf(fid,'</tr>\n');
    end
end
fprintf(fid,'</table>\n');
fprintf(fid,'</body></html>');
fclose(fid);
showinfo2('html-file',filehtml);







%% #################################################
% orthoslice
% display volumes using orthoslice

%% =============================================================
%% OVERLAY IMAGE AND SAVE AS PNG: as [1] slices or [2] othoview
%% =============================================================

f1='F:\data10\issue_exvivoSkullstrip\dat\20250801PBS_NS247_T2_DTI_MPM\AVGT.nii';
f2='F:\data10\issue_exvivoSkullstrip\dat\20250801PBS_NS247_T2_DTI_MPM\JD.nii';
% ---[1] MAKE PLLOT WITH SLICES
r=[];
r.alpha      =  [1  0.5];
r.blobthresh =  [];
r.cblabel    =  '';
r.clim       =  [   nan nan;  nan nan ];
r.cmap       =  { 'gray'    'RdYlBu_flip' };
r.mbarlabel  =  { ''    '' };
r.mcbardecimals =  [1];
r.mcbarfs       =  [9]; 
r.mcbarticks    =  [2];   
r.mroco      =  [NaN  NaN];
r.msliceidx  =  'n20';
r.mslicemm   =  [];
r.panel      =  [2];
r.saveas     =  '';
r.thresh     =  [  NaN        NaN   ;   0.6      1.4  ];
r.visible    =  [1  1];
r.hide=   0;   %             hide image: [0,1]
r.usebrainmask=1
orthoslice({f1 f2},r);
pas=fileparts(f2);
fo4=fullfile(pas,'coreg1_slices.png');
q=orthoslice('post','saveas',fo4,'dosave',1);

% ---[2] MAKE ORTHO-PLOT
r.panel      =  [1];
orthoslice({f1 f2},r);
fo4=fullfile(pas,'coreg2_ortho.png');
q=orthoslice('post','saveas',fo4,'dosave',1);



  %% =============================================================
  %% display 3 images using orthoslice
  %% =============================================================
 files =  { 'F:\data8\ortoslice_tests\AVGT.nii' 	
      'F:\data8\ortoslice_tests\_b1grey.nii' 
      'F:\data8\ortoslice_tests\_b2white.nii' 	
      'F:\data8\ortoslice_tests\_b3csf.nii' };
  r=[];   
  r.ce=[-1 -1 -1.5]  ;%  center/cursor-location
  r.alpha       =  [0.5  0.5  0.5  0.7];  %transparency                                                                                                                                 
  r.axolperc    =  [7];   %overlapp ov axis in percent                                                                                                                                                  
  r.bgcol       =  '0.93725 0.86667 0.86667'; %background-color                                                                                                                             
  r.cbarvisible =  [0  1  1  1  1]; % colorbar-visibility                                                                                                                                       
  r.clim        =  [0     495.24 ;  0.7 1 ;0.7 1 ; 0.4  1 ];                                                                                                                                     
  r.cmap        =  { 'gray' 	'Oranges' 	'Greens' 	'@yellow' };  %colormaps                                                                                                           
  r.cursorcol   =  [1 1 1 ]; %cursor-color                                                                                                                                                
  r.cursorwidth =  [1];    %cursor-width                                                                                                                                                  
  r.figwidth    =  [780];  %figure width in pixels                                                                                                                                                
  r.mbarlabel   =  { '' 	'GM' 	'WM' 	'csf' };  %cbar-labels 
  r.labelcol    =  [1 0 1]; %cbar-color
  r.mcbarfs     =  [11];      %cbar-fontsize                                                                                                                                             
  r.mcbarpos    =  [-70  20  10  100];   % last c-bar-location relativ to right-fig-size (pixels)                                                                                                                                  
  r.visible     =  [1  1  1  1]; %bg/overlay-images-visible                                                                                                                                          
  orthoslice(files,r);
  
  %% =============================================================
  %% display 3 images using orthoslice  from current study
  %% =============================================================
  global an
  pa_study=fileparts(an.datpath)
  pa_temp=fullfile(pa_study,'templates')
 files =  { fullfile(pa_temp,'AVGT.nii'    )	
            fullfile(pa_temp,'_b1grey.nii' )
            fullfile(pa_temp,'_b2white.nii')	
            fullfile(pa_temp,'_b3csf.nii'  ) };
  r=[];   
  r.ce=[-1 -1 -1.5]  ;%  center/cursor-location
  r.alpha       =  [0.5  0.5  0.5  0.7];  %transparency                                                                                                                                 
  r.axolperc    =  [7];   %overlapp ov axis in percent                                                                                                                                                  
  r.bgcol       =  '0.93725 0.86667 0.86667'; %background-color                                                                                                                             
  r.cbarvisible =  [0  1  1  1  1]; % colorbar-visibility                                                                                                                                       
  r.clim        =  [0     495.24 ;  0.7 1 ;0.7 1 ; 0.4  1 ];                                                                                                                                     
  r.cmap        =  { 'gray' 	'Oranges' 	'Greens' 	'@yellow' };  %colormaps                                                                                                           
  r.cursorcol   =  [1 1 1 ]; %cursor-color                                                                                                                                                
  r.cursorwidth =  [1];    %cursor-width                                                                                                                                                  
  r.figwidth    =  [780];  %figure width in pixels                                                                                                                                                
  r.mbarlabel   =  { '' 	'GM' 	'WM' 	'csf' };  %cbar-labels 
  r.labelcol    =  [1 0 1]; %cbar-color
  r.mcbarfs     =  [11];      %cbar-fontsize                                                                                                                                             
  r.mcbarpos    =  [-70  20  10  100];   % last c-bar-location relativ to right-fig-size (pixels)                                                                                                                                  
  r.visible     =  [1  1  1  1]; %bg/overlay-images-visible                                                                                                                                          
  orthoslice(files,r)
  
  
  
  







%% #################################################
% powerpoint
% make global PPT with images from animal-folders

%% ==============================================
%%  1) make global PPT with images from animal-folders
%% ===============================================
mdirs=antcb('getsubjects');
paout =pwd;
pptfile =fullfile(paout,'chimaps.pptx');
for j=1:length(mdirs)
    pam   =mdirs{j};
    [~,animal]=fileparts(pam);
    titlem  =['chimaps: ' animal ];
    [pngs]   = spm_select('FPList',pam,'^chimap_.*.png');    pngs=cellstr(pngs);
    tx=[ ['ANIMAL: '  pam ]; pngs];
    if j==1; doc='new'; else; doc='add'; end
    img2ppt(paout,pngs, pptfile,'size','A4l','doc',doc,...
        'crop',0,'gap',[0 0 ],'columns',1,'xy',[0 1 ],'wh',[ 25 5.9],...
        'title',titlem,'Tha','center','Tfs',20,'Tcol',[0 0 0],'Tbgcol',[0.3 0.74 0.93],...
        'text',tx,'tfs',8,'txy',[0 19],'tbgcol',[1 1 1],'disp',0);  
end
showinfo2(['pptfile'],pptfile);
%% #################################################
% powerpoint
% make PPT with multiple images on several ppt-slides
paout   =pwd;
paimg   =fullfile(pwd,'barplot_img');
pptfile =fullfile(paout,'barplot.pptx');
titlem  =['barplots'  ];
[fis]   = spm_select('FPList',paimg,'^bar.*.png');    fis=cellstr(fis);
tx      ={['path: '  paimg ]};

nimg_per_page  =6;           %number of images per plot
imgIDXpage     =unique([1:nimg_per_page:length(fis) length(fis)+1 ]);
for i=1:length(imgIDXpage)-1
    if i==1; doc='new'; else; doc='add'; end
    img_perslice=fis([imgIDXpage(i):imgIDXpage(i+1)-1]);
    img2ppt(paout,img_perslice, pptfile,'size','A4','doc',doc,...
        'crop',0,'gap',[0 0 ],'columns',2,'xy',[0 1.5 ],'wh',[ 10.5 nan],...
        'title',titlem,'Tha','center','Tfs',10,'Tcol',[1 1 1],'Tbgcol',[1 .8 0],...
        'text',tx,'tfs',6,'txy',[0 28],'tbgcol',[1 1 1]);
end






%% #################################################
% mricron
% display volumes in mricron

% show single volume in mricron
rmricron([], fullfile('F:\data8\2024_Stefanie_ORC1_24h_postMCAO\templates','AVGT.nii'))


% show overlay (gray-matter onto AVGT) 
pa='F:\data8\2024_Stefanie_ORC1_24h_postMCAO\templates';
f1=fullfile(pa,'AVGT.nii');
f2=fullfile(pa,'_b1grey.nii');
rmricron([], f1,f2,'actc');

%% #################################################
% mricron 
% splot-slices coronal

z=[];
z.bg_image       = 'F:\data8\mricron_makeSlices_plots\AVGT.nii';                                   % % background image, if empty, than "AVGT.nii" from template-folder is used
z.ovl_images     = { 'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_HET.nii'       % % get one/more images to separately overlay onto bg_image
                     'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_KO.nii'
                     'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_WT.nii' };
z.view           = 'coronal';                                                                      % % view: {coronal/sagittal/axial}
z.slices         = [80  95  110  125  140  155  170  185  200];                                    % % slices to plot
z.bg_clim        = [0  200];                                                                       % % background-image: intensity limits [min,max], if [nan nan]..automatically defined
z.ovl_cmap       = 'actc.lut';                                                                     % % overlay-image: colormap
z.ovl_clim       = [0  50];                                                                        % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined
z.opacity        = [50];                                                                           % % opacity: -1,0,20,40,50,60,80,100. A value of -1 signifies additive color blending
z.orthoview      = [1];                                                                            % % show orthogonal plot where brain is sliced; {0|1}
z.slicelabel     = [1];                                                                            % % add slice label  (rounded mm); {0|1}
z.OverslicePct   = [0];                                                                            % % percent overlapp slices
z.cbar_label     = 'lesion [%]';                                                                   % % colorbar: label, if empty cbar has no label
z.cbar_fs        = [12];                                                                           % % colorbar: fonsize
z.cbar_fcol      = [1  1  1];                                                                      % % colorbar: fontcolor a color
z.outdir         = fullfile(pwd,'slice1');                                                         % % output-dir, if empty plots/ppt-file in the DIR of the ovl_images
z.ppt_filename   = 'lesion33';                                                                     % % PPT-filename
z.plotdir_suffix = '_plots';                                                                       % % DIR contains png-files(located in "outdir"), DIR-name is defined by "ppt_filename"+"plotdir_suffix"
z.closeMricron   = [1];                                                                            % % close mricron afterwards
xplotslices_mricron(0,z);
  
%% #################################################
% mricron 
% splot-8 slices ov ANO-atlas, coronal
pa_study='F:\data8\2024_Stefanie_ORC1_24h_postMCAO'
pa_temp =fullfile(pa_study,'templates')
F1=fullfile(pa_temp,'AVGT.nii')
F2=fullfile(pa_temp,'ANO.nii')
z=[];
z.bg_image       = F1;                        % % background image, if empty, than "AVGT.nii" from template-folder is used
z.ovl_images     = F2       % % get one/more images to separately overlay onto bg_image
z.view           = 'coronal';                 % % view: {coronal/sagittal/axial}
z.slices         = ['n8'];                     % % slices to plot
z.bg_clim        = [0  200];                  % % background-image: intensity limits [min,max], if [nan nan]..automatically defined
z.ovl_cmap       = 'actc.lut';                % % overlay-image: colormap
z.ovl_clim       = [0  1000];                 % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined
z.opacity        = [50];                      % % opacity: -1,0,20,40,50,60,80,100. A value of -1 signifies additive color blending
z.orthoview      = [1];                       % % show orthogonal plot where brain is sliced; {0|1}
z.slicelabel     = [1];                       % % add slice label  (rounded mm); {0|1}
z.OverslicePct   = [0];                       % % percent overlapp slices
z.cbar_label     = 'ID';                      % % colorbar: label, if empty cbar has no label
z.cbar_fs        = [12];                            % % colorbar: fonsize
z.cbar_fcol      = [1  1  1];                       % % colorbar: fontcolor a color
z.outdir         = fullfile(pa_study,'__test1');    % % output-dir, if empty plots/ppt-file in the DIR of the ovl_images
z.ppt_filename   = 'ANO';                           % % PPT-filename
z.plotdir_suffix = '_plots';                        % % DIR contains png-files(located in "outdir"), DIR-name is defined by "ppt_filename"+"plotdir_suffix"
z.closeMricron   = [1];                             % % close mricron afterwards
xplotslices_mricron(0,z);

%% #################################################
% mricroGL-sliceplots
% using mricroGL to save slices

%% EXAMPLE: coronal ===============================================

z=[];
z.bg_image       = 'F:\data8\mricron_makeSlices_plots\AVGT.nii';                                    % % background image, if empty, than "AVGT.nii" from template-folder is used
z.ovl_images     = { 'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_HET.nii'
                     'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_KO.nii'
                     'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_WT.nii' };      % % get one/more images to separately overlay onto bg_image
z.view           = [2];                                                                             % % view: [1]sagittal; [2]coronal;[3]axial
z.slices         = 'cutR50n6';                                                 % % slices to plot
z.bg_clim        = [50  200];                                                                        % % background-image: intensity limits [min,max], if [nan nan]..automatically defined
z.ovl_cmap       = 'actc.lut';                                                                      % % overlay-image: colormap
z.ovl_clim       = [0  100];                                                                        % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined
z.opacity        = [70];                                                                            % % overlay opacity range: 0-100
z.slicelabel     = [0];                                                                             % % add slice label  (rounded mm); {0|1}
z.nrows          = [1];                                                                             % % number of rows to plot; default: 1
z.sliceOverlapp  = [0];                                                                             % % slice overlapp horizontally (left-right)
z.rowOverlapp    = [0];                                                                             % % rows overlapp (vertical overlap of rows)
z.cbar_label     = 'lesion [%]';                                                                    % % colorbar: label, if empty cbar has no label
z.cbar_fs        = [12];                                                                            % % colorbar: fonsize
z.cbar_fontname  = 'Helvetica';                                                                     % % fontName example: arial/consolas/Helvetica
z.cbar_fcol      = [1  1  1];                                                                       % % colorbar: fontcolor a color
z.sliceplot      = [1];                                                                             % % show orthogonal plot where brain is sliced; {0|1}
z.sliceplotDir   = [-1];                                                                             % % change direction of sliceplot
z.sliceplotDim   = [1];                                                                             % % dimension of the orthogonal sliceplot
z.linewidth      = [1];                                                                             % % linewidht of slices
z.linecolor      = [1  1  1];                                                                       % % line color of clices
z.outdir         = '';                                                                              % % output-dir, if empty plots/ppt-file in the DIR of the ovl_images
z.ppt_filename   = 'lesion_view2';                                                                        % % PPT-filename
z.plotdir_suffix = '_plots';                                                                        % % DIR contains png-files(located in "outdir"), DIR-name is defined by "ppt_filename"+"plotdir_suffix"
z.closeMricroGL  = [1];                                                                             % % close MricroGl afterwards
z.makePPT        = [1];                                                                             % % make powerpoint with image and infos
xplotslices_mricrogl(0,z);


%% EXAMPLE: sagittal ===============================================
z=[];
z.bg_image       = 'F:\data8\mricron_makeSlices_plots\AVGT.nii';                                    % % background image, if empty, than "AVGT.nii" from template-folder is used
z.ovl_images     = { 'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_HET.nii'
    'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_KO.nii'
    'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_WT.nii' };      % % get one/more images to separately overlay onto bg_image
z.view           = [2];                                                                             % % view: [1]sagittal; [2]coronal;[3]axial
z.slices         = 'cutR50n6';                                                 % % slices to plot
z.bg_clim        = [50  200];                                                                        % % background-image: intensity limits [min,max], if [nan nan]..automatically defined
z.ovl_cmap       = 'actc.lut';                                                                      % % overlay-image: colormap
z.ovl_clim       = [0  100];                                                                        % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined
z.opacity        = [70];                                                                            % % overlay opacity range: 0-100
z.slicelabel     = [0];                                                                             % % add slice label  (rounded mm); {0|1}
z.nrows          = [1];                                                                             % % number of rows to plot; default: 1
z.sliceOverlapp  = [0];                                                                             % % slice overlapp horizontally (left-right)
z.rowOverlapp    = [0];                                                                             % % rows overlapp (vertical overlap of rows)
z.cbar_label     = 'lesion [%]';                                                                    % % colorbar: label, if empty cbar has no label
z.cbar_fs        = [12];                                                                            % % colorbar: fonsize
z.cbar_fontname  = 'Helvetica';                                                                     % % fontName example: arial/consolas/Helvetica
z.cbar_fcol      = [1  1  1];                                                                       % % colorbar: fontcolor a color
z.sliceplot      = [1];                                                                             % % show orthogonal plot where brain is sliced; {0|1}
z.sliceplotDir   = [-1];                                                                             % % change direction of sliceplot
z.sliceplotDim   = [1];                                                                             % % dimension of the orthogonal sliceplot
z.linewidth      = [1];                                                                             % % linewidht of slices
z.linecolor      = [1  1  1];                                                                       % % line color of clices
z.outdir         = '';                                                                              % % output-dir, if empty plots/ppt-file in the DIR of the ovl_images
z.ppt_filename   = 'lesion_view2';                                                                        % % PPT-filename
z.plotdir_suffix = '_plots';                                                                        % % DIR contains png-files(located in "outdir"), DIR-name is defined by "ppt_filename"+"plotdir_suffix"
z.closeMricroGL  = [1];                                                                             % % close MricroGl afterwards
z.makePPT        = [1];                                                                             % % make powerpoint with image and infos
xplotslices_mricrogl(0,z);
%
%% EXAMPLE: axial ===============================================
z=[];
z.bg_image       = 'F:\data8\mricron_makeSlices_plots\AVGT.nii';                                    % % background image, if empty, than "AVGT.nii" from template-folder is used
z.ovl_images     = { 'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_HET.nii'
    'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_KO.nii'
    'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_WT.nii' };      % % get one/more images to separately overlay onto bg_image
z.view           = [3];                                                                             % % view: [1]sagittal; [2]coronal;[3]axial
z.slices         = 'cut50n8';                                                 % % slices to plot
z.bg_clim        = [50  200];                                                                        % % background-image: intensity limits [min,max], if [nan nan]..automatically defined
z.ovl_cmap       = 'actc.lut';                                                                      % % overlay-image: colormap
z.ovl_clim       = [0  100];                                                                        % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined
z.opacity        = [70];                                                                            % % overlay opacity range: 0-100
z.slicelabel     = [0];                                                                             % % add slice label  (rounded mm); {0|1}
z.nrows          = [1];                                                                             % % number of rows to plot; default: 1
z.sliceOverlapp  = [0];                                                                             % % slice overlapp horizontally (left-right)
z.rowOverlapp    = [0];                                                                             % % rows overlapp (vertical overlap of rows)
z.cbar_label     = 'lesion [%]';                                                                    % % colorbar: label, if empty cbar has no label
z.cbar_fs        = [12];                                                                            % % colorbar: fonsize
z.cbar_fontname  = 'Helvetica';                                                                     % % fontName example: arial/consolas/Helvetica
z.cbar_fcol      = [1  1  1];                                                                       % % colorbar: fontcolor a color
z.sliceplot      = [1];                                                                             % % show orthogonal plot where brain is sliced; {0|1}
z.sliceplotDir   = [-1];                                                                             % % change direction of sliceplot
z.sliceplotDim   = [1];                                                                             % % dimension of the orthogonal sliceplot
z.linewidth      = [1];                                                                             % % linewidht of slices
z.linecolor      = [1  1  1];                                                                       % % line color of clices
z.outdir         = '';                                                                              % % output-dir, if empty plots/ppt-file in the DIR of the ovl_images
z.ppt_filename   = 'lesion_view3';                                                                        % % PPT-filename
z.plotdir_suffix = '_plots';                                                                        % % DIR contains png-files(located in "outdir"), DIR-name is defined by "ppt_filename"+"plotdir_suffix"
z.closeMricroGL  = [1];                                                                             % % close MricroGl afterwards
z.makePPT        = [1];                                                                             % % make powerpoint with image and infos
xplotslices_mricrogl(0,z);

%% #################################################
% mricroGL-orthoview/plots
% using mricroGL to save orthoview-plots
% EXAMPLE: overlay each of the images in z.ovl_images separatly, put crosshair coordinaes 'z.xyzmm'
% make images & powerpoint
%% ====================================================================================
% EXAMPLE-1: overlay each of the images in z.ovl_images separatly, put crosshair coordinaes 'z.xyzmm'
% make images & powerpoint, force single-row
%% ====================================================================================
z=[];                                                                                                                                                                                                      
z.bg_image       = 'F:\data8\mricron_makeSlices_plots\AVGT.nii';                                   % % background image, if empty, than "AVGT.nii" from template-folder is used                            
z.ovl_images     = { 'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_HET.nii'       % % get one/more images to separately overlay onto bg_image                                             
                     'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_WT.nii' };                                                                                                             
z.bg_clim        = [50  200];                                                                      % % background-image: intensity limits [min,max], if [nan nan]..automatically defined                   
z.ovl_clim       = [0  100];                                                                       % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined                      
z.ovl_cmap       = 'actc.lut';                                                                     % % overlay-image: colormap                                                                             
z.opacity        = [70];                                                                           % % overlay opacity range: 0-100                                                                        
z.linewidth      = [5];                                                                            % % crosshairs-linewidht                                                                                
z.linecolor      = [1  1  1];                                                                      % % crosshairs-color                                                                                    
z.xyzmm          = [1 -6 -2 ; -0.5 -0.5 -0.5  ];                                                   % % xyz-coordinates in mm (nx3-matrix)                                                                                                                                                                                                                               
z.png_SingleRow  = [1];                                                                            % % force all views into one row; {0|1}                                                                 
z.png_views      = [1  2  3];                                                                      % % views to keep; default:[1 2 3] which is coronal,sagittal, axial ; {[1 2 3]|[1 2]|[1 3]|[2 3]}       
z.cbar_label     = 'lesion [%]';                                                                   % % colorbar: label, if empty cbar has no label                                                         
z.cbar_fs        = [12];                                                                           % % colorbar: fonsize                                                                                   
z.cbar_fontname  = 'Helvetica';                                                                    % % fontName example: arial/consolas/Helvetica                                                          
z.cbar_fcol      = [1  1  1];                                                                      % % colorbar: fontcolor a color                                                                         
z.outdir         = '';                                                                             % % output-dir, if empty plots/ppt-file in the DIR of the ovl_images                                    
z.ppt_filename   = 'ortho2';                                                                       % % PPT-filename                                                                                        
z.plotdir_suffix = '_plots';                                                                       % % DIR contains png-files(located in "outdir"), DIR-name is defined by "ppt_filename"+"plotdir_suffix" 
z.makePPT        = [1];                                                                            % % make powerpoint with image and infos                                                                
z.sort           = 'coordinate';                                                                    % % png-images in powerpoint is sorted after  {coordinate|image}                                         
z.closeMricroGL  = [1];                                                                            % % close MricroGl afterwards                                                                           
z.mricroGL       = '';                                                                             % % <optional> specify fullpath name of MRicroGL-exe/app if not otherwise found (SEE HELP)              
xplotortho_mricrogl(0,z);

%% ====================================================================================
% EXAMPLE-2: as before but use two rows (z.png_SingleRow=[0])
%% ====================================================================================
z=[];                                                                                                                                                                                                      
z.bg_image       = 'F:\data8\mricron_makeSlices_plots\AVGT.nii';                                   % % background image, if empty, than "AVGT.nii" from template-folder is used                            
z.ovl_images     = { 'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_HET.nii'       % % get one/more images to separately overlay onto bg_image                                             
                     'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_WT.nii' };                                                                                                             
z.bg_clim        = [50  200];                                                                      % % background-image: intensity limits [min,max], if [nan nan]..automatically defined                   
z.ovl_clim       = [0  100];                                                                       % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined                      
z.ovl_cmap       = 'actc.lut';                                                                     % % overlay-image: colormap                                                                             
z.opacity        = [70];                                                                           % % overlay opacity range: 0-100                                                                        
z.linewidth      = [5];                                                                            % % crosshairs-linewidht                                                                                
z.linecolor      = [1  1  1];                                                                      % % crosshairs-color                                                                                    
z.xyzmm          = [1 -6 -2 ; -0.5 -0.5 -0.5  ];                                                   % % xyz-coordinates in mm (nx3-matrix)                                                                                                                                                                                                                                                                                                                                                                                      
z.png_SingleRow  = [0];                                                                            % % force all views into one row; {0|1}                                                                 
z.png_views      = [1  2  3];                                                                      % % views to keep; default:[1 2 3] which is coronal,sagittal, axial ; {[1 2 3]|[1 2]|[1 3]|[2 3]}       
z.cbar_label     = 'lesion [%]';                                                                   % % colorbar: label, if empty cbar has no label                                                         
z.cbar_fs        = [12];                                                                           % % colorbar: fonsize                                                                                   
z.cbar_fontname  = 'Helvetica';                                                                    % % fontName example: arial/consolas/Helvetica                                                          
z.cbar_fcol      = [1  1  1];                                                                      % % colorbar: fontcolor a color                                                                         
z.outdir         = '';                                                                             % % output-dir, if empty plots/ppt-file in the DIR of the ovl_images                                    
z.ppt_filename   = 'ortho2';                                                                       % % PPT-filename                                                                                        
z.plotdir_suffix = '_plots';                                                                       % % DIR contains png-files(located in "outdir"), DIR-name is defined by "ppt_filename"+"plotdir_suffix" 
z.makePPT        = [1];                                                                            % % make powerpoint with image and infos                                                                
z.sort           = 'coordinate';                                                                    % % png-images in powerpoint is sorted after  {coordinate|image}                                         
z.closeMricroGL  = [1];                                                                            % % close MricroGl afterwards                                                                           
z.mricroGL       = '';                                                                             % % <optional> specify fullpath name of MRicroGL-exe/app if not otherwise found (SEE HELP)              
xplotortho_mricrogl(0,z); 

%% ====================================================================================
% EXAMPLE-3: as EXAMPLE-2 but show create only coronar slices (z.png_views= [1];  )
%% ====================================================================================
z=[];                                                                                                                                                                                                      
z.bg_image       = 'F:\data8\mricron_makeSlices_plots\AVGT.nii';                                   % % background image, if empty, than "AVGT.nii" from template-folder is used                            
z.ovl_images     = { 'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_HET.nii'       % % get one/more images to separately overlay onto bg_image                                             
                     'F:\data8\mricron_makeSlices_plots\MAPpercent_x_masklesion_24h_WT.nii' };                                                                                                             
z.bg_clim        = [50  200];                                                                      % % background-image: intensity limits [min,max], if [nan nan]..automatically defined                   
z.ovl_clim       = [0  100];                                                                       % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined                      
z.ovl_cmap       = 'actc.lut';                                                                     % % overlay-image: colormap                                                                             
z.opacity        = [70];                                                                           % % overlay opacity range: 0-100                                                                        
z.linewidth      = [5];                                                                            % % crosshairs-linewidht                                                                                
z.linecolor      = [1  1  1];                                                                      % % crosshairs-color                                                                                    
z.xyzmm          = [1 -6 -2 ; -0.5 -0.5 -0.5  ];                                                   % % xyz-coordinates in mm (nx3-matrix)                                                                                                                                                                                                                               
z.png_SingleRow  = [1];                                                                            % % force all views into one row; {0|1}                                                                 
z.png_views      = [1];                                                                            % % views to keep; default:[1 2 3] which is coronal,sagittal, axial ; {[1 2 3]|[1 2]|[1 3]|[2 3]}       
z.cbar_label     = 'lesion [%]';                                                                   % % colorbar: label, if empty cbar has no label                                                         
z.cbar_fs        = [12];                                                                           % % colorbar: fonsize                                                                                   
z.cbar_fontname  = 'Helvetica';                                                                    % % fontName example: arial/consolas/Helvetica                                                          
z.cbar_fcol      = [1  1  1];                                                                      % % colorbar: fontcolor a color                                                                         
z.outdir         = '';                                                                             % % output-dir, if empty plots/ppt-file in the DIR of the ovl_images                                    
z.ppt_filename   = 'ortho2';                                                                       % % PPT-filename                                                                                        
z.plotdir_suffix = '_plots';                                                                       % % DIR contains png-files(located in "outdir"), DIR-name is defined by "ppt_filename"+"plotdir_suffix" 
z.makePPT        = [1];                                                                            % % make powerpoint with image and infos                                                                
z.sort           = 'coordinate';                                                                    % % png-images in powerpoint is sorted after  {coordinate|image}                                         
z.closeMricroGL  = [1];                                                                            % % close MricroGl afterwards                                                                           
z.mricroGL       = '';                                                                             % % <optional> specify fullpath name of MRicroGL-exe/app if not otherwise found (SEE HELP)              
xplotortho_mricrogl(0,z); 

%% ============================================================
% EXAMPLE-4: plot ANO-atlas at specifix mm-coordinates
%% ============================================================
z=[];                                                                                                                                                                                      
z.bg_image       = 'F:\data8\mricron_makeSlices_plots\templates\AVGT.nii';        % % background image; if empty, "AVGT.nii" from the template folder is used                              
z.ovl_images     = { 'F:\data8\mricron_makeSlices_plots\templates\ANO.nii' };     % % overlay one or more images onto bg_image                                                             
z.bg_clim        = [50  200];                                                     % % background image intensity limits [min,max]; [nan nan] = auto                                        
z.ovl_clim       = [0  1000];                                                     % % overlay image intensity limits [min,max]; [nan nan] = auto                                           
z.ovl_cmap       = 'actc.clut';                                                   % % overlay colormap                                                                                     
z.opacity        = [50];                                                          % % overlay opacity (0-100)                                                                              
z.linewidth      = [5];                                                           % % crosshair line width                                                                                 
z.linecolor      = [1  1  1];                                                     % % crosshair color (RGB, range 0-1)                                                                     
z.xyzmm          = [0 -7 -4; 0 -4 -4 ; 0 -1 -2; 0 2 -2 ]                         % % XYZ coordinates in mm (n×3 matrix)                                                                                                                                                                                                          
z.png_SingleRow  = [1];                                                           % % force all views into one row; {0|1}                                                                  
z.png_views      = [1  2  3];                                                     % % views to keep; default: [1 2 3] (coronal, sagittal, axial)                                           
z.cbar_label     = 'atlas IDs';                                                   % % colorbar label; empty = no label                                                                     
z.cbar_fs        = [12];                                                          % % colorbar font size                                                                                   
z.cbar_fontname  = 'Helvetica';                                                   % % colorbar font name (e.g., Arial, Consolas, Helvetica)                                                
z.cbar_fcol      = [1  1  1];                                                     % % colorbar font color                                                                                  
z.outdir         = 'F:\data8\mricron_makeSlices_plots\results2';                % % output directory; if empty, plots/PPT are stored in "ovl_images" DIR                                 
z.ppt_filename   = 'ABA_atlas';                                                       % % PowerPoint filename                                                                                  
z.plotdir_suffix = '_plots';                                                      % % subdirectory for PNG files (in "outdir"), named as "ppt_filename" + "plotdir_suffix"                 
z.makePPT        = [1];                                                           % % create PowerPoint with images and info                                                               
z.sort           = 'coordinate';                                                  % % sort PNGs in PowerPoint by {coordinate|image}                                                        
z.closeMricroGL  = [1];                                                           % % close MRIcroGL after execution                                                                       
z.mricroGL       = '';                                                            % % <optional> specify full path to MRIcroGL exe/app if not auto-detected (SEE HELP)                     
xplotortho_mricrogl(0,z);  

  
%% #################################################
% mricroGL-colorize brain region from atlas
% save as  png, create ppt-file

%% =============================================================
%% EXAMPLE-1: ANTx-projext is already loaded: no need to specify 'bg_image','bg_mask' and 'atlas_image', because
%% the study's template files are used : 'AVGT.nii', 'AVGTmask.nii' and 'ANO.nii'  
%% For regions specified in 'regions' create PNG-files and a PPT-file,region-color is red
%% =============================================================
    z=[];                                                                                                                                                                                                                                   
    z.bg_image     = '';                    % % background image, if empty, "AVGT.nii" from template-folder is used                                                                                
    z.bg_mask      = '';                    % % image mask, if empty, "AVGTmask.nii" from template-folder is used                                                                                  
    z.atlas_image  = '';                    % % atlas (NIFTI), if empty, "ANO.nii" from template-folder is used                                                                                    
    z.regions      = { 'L_Prelimbic area'   % % enter regons or select regionfile (Excelfile with regions,1st column) or select regions from Atlas (Excelfile such as "ANO.xlsx")                  
                       'R_Prelimbic area' 
                       'L_Orbital area' 
                       'Caudoputamen'};                                                                                                                                                                                                  
    z.bg_clim      = [50  200];             % % background-image: intensity limits [min,max], if [nan nan]..automatically defined                                                                  
    z.ovl_cmap     = '1red.clut';           % % overlay-image: colormap                                                                                                                            
    z.ovl_clim     = [0  1];                % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined                                                                     
    z.opacity      = [30];                  % % overlay opacity range: 0-100                                                                                                                       
    z.linewidth    = [5];                   % % linewidth of slice cutting line                                                                                                                    
    z.linecolor    = [0  0  0];             % % line color of slice cutting line                                                                                                                   
    z.outdir       = '';                    % % output-dir, if empty plots/ppt-file in current directory                                                                                           
    z.subdir       = 'test5';               % % subdir in outdir, contains created png-files, can be <empty>                                                                                       
    z.ppt_filename = 'regions';             % % PPT-filename                                                                                                                                       
    z.cleanup      = [1];                   % % remove temporarily created NIFTIs,{0|1}                                                                                                            
    z.makePPT      = [1];                   % % make Powerpoint-file with image and infos, {0|1}                                                                                                   
    z.mricroGL     = '';                    % % <optional> specify fullpath name of MRicroGL-exe/app if not otherwise found (SEE HELP)                                                             
    xcolorregion_mricrogl(0,z);
%% =============================================================
%% EXAMPLE-2: ANTx-projext is already loaded, SHORTEST VERSION
% Antx-project must be loaded before, create colored regions using default parameter
% output (png-images and pptfile) is saved in <study>\results\regioncolorized
% using default AVGT.nii, AVGTmask and ANO.nii from template folder
% Although not explicitely occuring in the corresponding region-file 'ANO.xlsx', we can separately display the
% left and right hemispheric regions when adding the prefix 'L_' and 'R_' in the region-names (example:
% 'L_Primary motor area' or 'R_Primary motor area')
%% =============================================================    
    z=[];
    z.regions= {...
        'L_Primary motor area'        % % enter regons or select regionfile (Excelfile with regions,1st column) or select regions from Atlas (Excelfile such as "ANO.xlsx")
        'R_Primary motor area'
        'Primary motor area'
        'L_Caudoputamen'
        'R_Caudoputamen'
        'Caudoputamen'
        };                                                                                                                                                                            % % <optional> specify fullpath name of MRicroGL-exe/app if not otherwise found (SEE HELP)
    xcolorregion_mricrogl(0,z);

  
%% =============================================================
%% EXAMPLE-3: independent from loaded ANTx-project 
%% =============================================================
    pastudy='F:\data8\sarah\sarah_plots_26jan24';
    z=[];
    z.bg_image     = fullfile(pastudy,'templates','AVGT.nii');        % % background image, if empty, "AVGT.nii" from template-folder is used
    z.bg_mask      = fullfile(pastudy,'templates','AVGTmask.nii');    % % image mask, if empty, "AVGTmask.nii" from template-folder is used
    z.atlas_image  = fullfile(pastudy,'templates','ANO.nii');         % % atlas (NIFTI), if empty, "ANO.nii" from template-folder is used
    z.regions      = {'Caudoputamen' 'L_Primary motor area'}          % % enter regons or select regionfile (Excelfile with regions,1st column) or select regions from Atlas (Excelfile such as "ANO.xlsx")
    z.bg_clim      = [NaN  NaN];                                      % % background-image: intensity limits [min,max], if [nan nan]..automatically defined
    z.ovl_cmap     = '3blue.clut';                                    % % overlay-image: colormap
    z.ovl_clim     = [NaN  NaN];                                      % % overlay-image: intensity limits [min,max], if [nan nan]..automatically defined
    z.opacity      = [40];                                            % % overlay opacity range: 0-100
    z.linewidth    = [1];                                             % % linewidth of slice cutting line
    z.linecolor    = [0  0  0];                                       % % line color of slice cutting line
    z.outdir       = fullfile(pastudy,'results','___colRegsTest')     % % output-dir, if empty plots/ppt-file in current directory
    z.subdir       = '';                                              % % subdir in outdir, contains created png-files, can be <empty>
    z.ppt_filename = 'test2';                                         % % PPT-filename
    z.cleanup      = [1];                                             % % remove temporarily created NIFTIs,{0|1}
    z.makePPT      = [1];                                             % % make Powerpoint-file with image and infos, {0|1}
    z.mricroGL     = '';                                              % % <optional> specify fullpath name of MRicroGL-exe/app if not otherwise found (SEE HELP)
    xcolorregion_mricrogl(0,z);

%% #################################################
% mricroGL-diverse
% run mricrogl-script (explicit mricrogl-path)
system(['"C:\paulprogramme\MRIcroGL\MRIcroGL.exe" "F:\data9\susanne_imghdr\my_xt2_nosaveBPM.py" &'])

% run mricrogl-script (automatically obtain mricrogl-path)
system(['"' xplotslices_mricrogl('path_mricrogl') '" "F:\data9\susanne_imghdr\my_xt2_nosaveBPM.py" &'])


% ==============================================
%%  overlay mask onto BG-image, and rotate 
% ===============================================
F1='F:\data9\susanne_imghdr\20250313MO_SCI_Ko01_sag.nii'  ;%BG-image
F2='F:\data9\susanne_imghdr\mask.nii'                     ;%FG-image
cm={
 'import gl'
 'gl.resetdefaults()'
 'gl.scriptformvisible(0)'
 'ktime= 60'
 'ksteps= 72'
 'gl.resetdefaults()'
 ['gl.loadimage('''     strrep(F1,filesep,[filesep filesep]) ''')']
 ['gl.overlayload('''   strrep(F2,filesep,[filesep filesep]) ''')']
 'gl.minmax(0, 0.5,2.6)'
 'gl.minmax(1, 0, 2)'
 'gl.opacity(1,90)'
 'gl.colorname(1,''actc'')'
 'gl.colorbarposition(0)'
 'gl.backcolor(255,255,255)'
 '#gl.cameradistance(1)'
 'for x in range(1, ksteps):'
 '  #gl.azimuthelevation(160+(x*5),30)'
 '  gl.azimuthelevation(90,120+(x*5))'
 '  gl.wait(ktime)'
 '#adjust color scheme to show kidneys'
 'gl.colorname(0,''bone'')'
 'gl.shadername(''Tomography'')'
 '#gl.shaderadjust(''brighten'', 1.2)'
 'for x in range(1, ksteps):'
 '  gl.azimuthelevation(160+(x*5),30)'
 '  gl.wait(ktime)'
 'gl.scriptformvisible(1)'
};
cm2=strjoin(cm,'^');
exefile=xplotslices_mricrogl('path_mricrogl')
cmd=(['"' exefile '"' ' -s "' cm2 '" &']);
system(cmd );

%% #################################################
% mricroGL-diverse
% make animated GIF using mricroGL
%% ===============================================

F1    ='F:\data9\susanne_imghdr\20250313MO_SCI_Ko01_sag.nii'; %BG-image
F2    ='F:\data9\susanne_imghdr\mask.nii'                   ; %FG-image
rotations=[1 1]; %[pitch yaw]-rotation,  each{0|1}; [1 1]:pitch&yaw rotation; [1 0]:pitch only; [0 1]:yaw only 
ktime = 60; %pause between rotations [ms]
ksteps= 10; %rotational steps
outdir='F:\data9\susanne_imghdr\img4';  %PATH WERE IMAGES ARE STORED (used to created animGIF)
dosave    =1;  %save BMP {0|1}; [0]: no PNG-files created & no animGIF created
outputGIF = fullfile('F:\data9\susanne_imghdr', 'rotation_movie4.gif'); %animGIF: filename
delayTime = 0.2;  %animGIF: seconds between frames (e.g., 0.1 = 10 fps)
% ===============================================
cm={
 ['ktime=  ' num2str(ktime)]
 ['ksteps= ' num2str(ksteps)]
 ['dosave='  num2str(dosave)]
 ['output_folder = ''' strrep(outdir,filesep,[filesep filesep])  '''']
 ['rotations = [' num2str(rotations(1)) ',' num2str(rotations(2)) ']']
 'import gl'
 'import os'
 'import glob'
 'gl.resetdefaults()'
 'gl.scriptformvisible(0)'
 ['gl.loadimage('''     strrep(F1,filesep,[filesep filesep]) ''')']
 ['gl.overlayload('''   strrep(F2,filesep,[filesep filesep]) ''')']
 'gl.minmax(0, 0.5,2.6)'
 'gl.minmax(1, 0, 2)'
 'gl.opacity(1,90)'
 'gl.colorname(1,''actc'')'
 'gl.colorbarposition(0)'
 'gl.backcolor(255,255,255)'
 'if not os.path.exists(output_folder):'
 '    os.makedirs(output_folder)'
 'else:'
 '    if dosave==1:'
 '    	[os.remove(f) for f in glob.glob(output_folder+''\\/*.png'')]'
 'x=0'
 'if rotations[0] == 1:'
 '   for x in range(1, ksteps):'
 '       gl.azimuthelevation(90,120+(x*5))'
 '       gl.wait(ktime)'
 '       if dosave==1:'
 '          gl.savebmp(output_folder+''\\''+str(x)+''.png'')'
 ''
 'if rotations[1] == 1:'
 '   for y in range(1, ksteps):'
 '       gl.azimuthelevation(160+(y*5),30)'
 '       gl.wait(ktime)'
 '       if dosave==1:'
 '          gl.savebmp(output_folder+''\\''+str(x+y)+''.png'')'
 ''
 'gl.scriptformvisible(1)'
 'gl.wait(2000)'
 'gl.quit()' 
};
cm2=strjoin(cm,'^');
exefile=xplotslices_mricrogl('path_mricrogl')
cmd=(['"' exefile '"' ' -s "' cm2 '" ']);
system(cmd );
showinfo2(['imagePath:'],outdir);
% ====[SAVE AS NIMATED GIF]===========================================
imgFiles = dir(fullfile(outdir, '*.png'));
if isempty(imgFiles);  error('No PNG files found in %s', outdir);end
imgFiles = natsort({imgFiles(:).name}');% Sort files alphabetically
for k = 1:length(imgFiles)
    imgPath = fullfile(outdir, imgFiles{k});
    [img, cmap] = imread(imgPath);
    img = imresize(img, 0.5);
    if size(img, 3) == 3  % RGB image , % Convert to indexed image with colormap if needed
         [imgInd, cmap] = rgb2ind(img, 128);
    else
        imgInd = img; cmap = gray(256); % already grayscale
    end
    if k == 1 % First frame — create the GIF file
        imwrite(imgInd, cmap, outputGIF, 'gif', 'LoopCount', Inf, 'DelayTime', delayTime);
    else % Append subsequent frames
        imwrite(imgInd, cmap, outputGIF, 'gif', 'WriteMode', 'append', 'DelayTime', delayTime);
    end
end
fprintf('Animated GIF saved to:\n%s\n', outputGIF);
showinfo2(['gif:'],outputGIF); 

%% #################################################
% mricroGL-diverse
% make several animated GIFs using mricroGL
% animated gifs created from all '.*Ko.*_mask.nii'-files in folder 'path_files'
path_files='H:\Daten-2\Imaging\AG_Eickholt_SCI\segmentation'
[fi] = spm_select('FPList',path_files,'.*Ko.*_mask.nii')
fi=cellstr(fi);
for i=1:length(fi)
    name0=fi{i};
    [~,namemask]=fileparts(name0);
    name=strrep(namemask,'_mask','');
    
    F1=fullfile(path_files,[name '.nii']);%BG-image
    F2=fi{i};%FG-image
    rotations=[1 1]; %[pitch yaw]-rotation,  each{0|1}; [1 1]:pitch&yaw rotation; [1 0]:pitch only; [0 1]:yaw only
    ktime = 30; %pause between rotations [ms]
    ksteps= 100; %rotational steps
    outdir=fullfile(path_files,['imgs_' name])  ;  %PATH WERE IMAGES ARE STORED (used to created animGIF)
    dosave    =1;  %save BMP {0|1}; [0]: no PNG-files created & no animGIF created
    outputGIF = fullfile(path_files,['movie_' name '.gif' ]); %animGIF: filename
    delayTime = 0.2;  %animGIF: seconds between frames (e.g., 0.1 = 10 fps)
    % ===============================================
    cm={
        ['ktime=  ' num2str(ktime)]
        ['ksteps= ' num2str(ksteps)]
        ['dosave='  num2str(dosave)]
        ['output_folder = ''' strrep(outdir,filesep,[filesep filesep])  '''']
        ['rotations = [' num2str(rotations(1)) ',' num2str(rotations(2)) ']']
        'import gl'
        'import os'
        'import glob'
        'gl.resetdefaults()'
        'gl.scriptformvisible(0)'
        ['gl.loadimage('''     strrep(F1,filesep,[filesep filesep]) ''')']
        ['gl.overlayload('''   strrep(F2,filesep,[filesep filesep]) ''')']
        'gl.minmax(0, 0.5,2.6)'
        'gl.minmax(1, 0, 2)'
        'gl.opacity(1,90)'
        'gl.colorname(1,''actc'')'
        'gl.colorbarposition(0)'
        'gl.backcolor(255,255,255)'
        'if not os.path.exists(output_folder):'
        '    os.makedirs(output_folder)'
        'else:'
        '    if dosave==1:'
        '    	[os.remove(f) for f in glob.glob(output_folder+''\\/*.png'')]'
        'x=0'
        'if rotations[0] == 1:'
        '   for x in range(1, ksteps):'
        '       gl.azimuthelevation(90,120+(x*5))'
        '       gl.wait(ktime)'
        '       if dosave==1:'
        '          gl.savebmp(output_folder+''\\''+str(x)+''.png'')'
        ''
        'if rotations[1] == 1:'
        '   for y in range(1, ksteps):'
        '       gl.azimuthelevation(160+(y*5),30)'
        '       gl.wait(ktime)'
        '       if dosave==1:'
        '          gl.savebmp(output_folder+''\\''+str(x+y)+''.png'')'
        ''
        'gl.scriptformvisible(1)'
        'gl.wait(2000)'
        'gl.quit()'
        };
    cm2=strjoin(cm,'^');
    exefile=xplotslices_mricrogl('path_mricrogl')
    % exefile='D:\software\MRIcroGL\MRIcroGL\MRIcroGL.exe'
    cmd=(['"' exefile '"' ' -s "' cm2 '" ']);
    system(cmd );
    showinfo2(['imagePath:'],outdir);
    % ====[SAVE AS NIMATED GIF]===========================================
    imgFiles = dir(fullfile(outdir, '*.png'));
    if isempty(imgFiles);  error('No PNG files found in %s', outdir);end
    imgFiles = natsort({imgFiles(:).name}');% Sort files alphabetically
    for k = 1:length(imgFiles)
        imgPath = fullfile(outdir, imgFiles{k});
        [img, cmap] = imread(imgPath);
        img = imresize(img, 0.5);
        if size(img, 3) == 3  % RGB image , % Convert to indexed image with colormap if needed
            [imgInd, cmap] = rgb2ind(img, 128);
        else
            imgInd = img; cmap = gray(256); % already grayscale
        end
        if k == 1 % First frame — create the GIF file
            imwrite(imgInd, cmap, outputGIF, 'gif', 'LoopCount', Inf, 'DelayTime', delayTime);
        else % Append subsequent frames
            imwrite(imgInd, cmap, outputGIF, 'gif', 'WriteMode', 'append', 'DelayTime', delayTime);
        end
    end
    fprintf('Animated GIF saved to:\n%s\n', outputGIF);
    showinfo2(['gif:'],outputGIF);
    
end




%% #################################################
% mricroGL-diverse
% make animated GIF (AVGT & ANO) using mricroGL
F1    ='F:\data9\region_redering_mricrogl\templates\x_t2.nii'; %BG-image
F2    ='F:\data9\region_redering_mricrogl\templates\ANO.nii' ; %FG-image
rotations=[1 1]; %[pitch yaw]-rotation,  each{0|1}; [1 1]:pitch&yaw rotation; [1 0]:pitch only; [0 1]:yaw only 
ktime = 60; %pause between rotations [ms]
ksteps= 10; %rotational steps
outdir='F:\data9\susanne_imghdr\img5';  %PATH WERE IMAGES ARE STORED (used to created animGIF)
dosave    =1;  %save BMP {0|1}; [0]: no PNG-files created & no animGIF created
outputGIF = fullfile('F:\data9\susanne_imghdr', 'rotation_movie5.gif'); %animGIF: filename
delayTime = 0.2;  %animGIF: seconds between frames (e.g., 0.1 = 10 fps)
% ===============================================
cm={
 ['ktime=  ' num2str(ktime)]
 ['ksteps= ' num2str(ksteps)]
 ['dosave='  num2str(dosave)]
 ['output_folder = ''' strrep(outdir,filesep,[filesep filesep])  '''']
 ['rotations = [' num2str(rotations(1)) ',' num2str(rotations(2)) ']']
 'import gl'
 'import os'
 'import glob'
 'gl.resetdefaults()'
 'gl.scriptformvisible(0)'
 ['gl.loadimage('''     strrep(F1,filesep,[filesep filesep]) ''')']
 ['gl.overlayload('''   strrep(F2,filesep,[filesep filesep]) ''')']
 
 'gl.minmax(0, 10,100)'
 'gl.minmax(1, 1, 1000)'
 'gl.opacity(  0, 100)'
 'gl.opacity(  1 ,90)'
 'gl.colorname(1 ,''actc'')'
 'gl.cameradistance(2)'
 'gl.colorname(0,''bone'')'
 '#gl.shadername(''Tomography'')'
 '#gl.shaderadjust(''brighten'', 3)'
 'gl.cutout(0,0,0,.5,1,1)'
 'gl.colorname(1,''actc'')'
 
 'gl.colorbarposition(0)'
 'gl.backcolor(255,255,255)'
 'if not os.path.exists(output_folder):'
 '    os.makedirs(output_folder)'
 'else:'
 '    if dosave==1:'
 '    	[os.remove(f) for f in glob.glob(output_folder+''\\/*.png'')]'
 'x=0'
 'if rotations[0] == 1:'
 '   for x in range(1, ksteps):'
 '       gl.azimuthelevation(90,120+(x*5))'
 '       gl.wait(ktime)'
 '       if dosave==1:'
 '          gl.savebmp(output_folder+''\\''+str(x)+''.png'')'
 ''
 'if rotations[1] == 1:'
 '   for y in range(1, ksteps):'
 '       gl.azimuthelevation(160+(y*5),30)'
 '       gl.wait(ktime)'
 '       if dosave==1:'
 '          gl.savebmp(output_folder+''\\''+str(x+y)+''.png'')'
 ''
 'gl.scriptformvisible(1)'
 'gl.wait(2000)'
 'gl.quit()' 
};
cm2=strjoin(cm,'^');
exefile=xplotslices_mricrogl('path_mricrogl')
cmd=(['"' exefile '"' ' -s "' cm2 '" ']);
system(cmd );
showinfo2(['imagePath:'],outdir);
% ====[SAVE AS NIMATED GIF]===========================================
imgFiles = dir(fullfile(outdir, '*.png'));
if isempty(imgFiles);  error('No PNG files found in %s', outdir);end
imgFiles = natsort({imgFiles(:).name}');% Sort files alphabetically
for k = 1:length(imgFiles)
    imgPath = fullfile(outdir, imgFiles{k});
    [img, cmap] = imread(imgPath);
    img = imresize(img, 0.5);
    if size(img, 3) == 3  % RGB image , % Convert to indexed image with colormap if needed
         [imgInd, cmap] = rgb2ind(img, 128);
    else
        imgInd = img; cmap = gray(256); % already grayscale
    end
    if k == 1 % First frame — create the GIF file
        imwrite(imgInd, cmap, outputGIF, 'gif', 'LoopCount', Inf, 'DelayTime', delayTime);
    else % Append subsequent frames
        imwrite(imgInd, cmap, outputGIF, 'gif', 'WriteMode', 'append', 'DelayTime', delayTime);
    end
end
fprintf('Animated GIF saved to:\n%s\n', outputGIF);
showinfo2(['gif:'],outputGIF); 











   
 
%% #################################################
% chisquaretest
% xstat_chisquarePlot:  example-1
pares='F:\data8\2024_Stefanie_ORC1_24h_postMCAO\results\stat_x_c_angiomask_blk5_p0.05';
z=[];
z.numOverlays   = [2];        % % number of overlays, {1 or 2}
z.dir           = pares;      % % folder with chisquareResults
z.suffix        = '_ovl2';    % % add suffix to powerpoint to not overwrite previous files
z.alpha         = [1  .8  1];  % % transparency [images:1,2,3]
z.cbarvisible   = [0  1  0];  % % colorbar visibility  [images:1,2,3]
z.clim          = [0 200; 1 3; 0 3];      % % color-limits, [images:1,2,3]:[[min max];[min max];[min max]]
% z.cmap          = { 'gray','autumnFLIP','isoLime'  };  % % colormaps, [images:1,2,3] see: dummyColormap
% z.cmap          = { 'gray' 	'autumnFLIP' 	'isoFuchsia' }; 
% z.cmap          = { 'gray' 	'winter' 	'isoFuchsia' };   
z.cmap          = { 'gray' 	'winterFLIP' 	'isoFuchsia' }; 
z.mbarlabel     = { '' 'OR' '' };                % % cbarlabels, [images:1,2,3]
z.mcbarticks    = [2];                           % % number of ticks in barlabel
z.visible       = [1  1  1];                     % % image visibility,[images:1,2,3]
z.usebrainmask  = [0];                           % % use brainMask to get rid off outerbrain activity {0|1}
xstat_chisquarePlot(0,z);


%% #################################################
% chisquaretest
% run chisquaretest

% xstat_chisquare:  example-1
pastudy   ='F:\data8\2024_Stefanie_ORC1_24h_postMCAO';
groupfile =fullfile(pastudy, 'animal_groups_24hMCAO.xlsx');
% pacode    =fullfile(pastudy,'chisquare_test')
% addpath(pacode)

cd(pastudy)
antcb('close')
ant; antcb('load',fullfile(pastudy,'proj.m')); drawnow;
antcb('close')

file='x_c_angiomask.nii'

% blocksize x hthresh
pars=[...
%     5   0.001
%     0   0.001
    5   0.05
%     0   0.05
    ];

for i=1:size(pars,1)
    z=[];
    z.image        = file;                                                                       % % binary image to make statistic on
    z.groupfile    = groupfile;     % % groupfile(excelfile) with animmals and group
    z.atlas        = '';                                                                                           % % nifti-atlas, if empty the default template-atlas is used
    z.outdir       = '';                                                                                           % % output-dir, if empty the default results-folder is used as upper dir
    z.suffix       = '';                                                                                           % % add suffix-string to final output-dir
    z.useUnionMask = [1];                                                                                          % % [1] use union of all image-files as mask, [0] use AVGTmask from templates-dir
    z.hthresh      = pars(i,2);%[0.05];                                                                                      % % high-threshold such as 0.05
    z.blocksize    = pars(i,1) ;%blocksize(i);%[5];                                                                                          % % if value above 0 use block-shuffling approach (less conservative), must be integer
    z.nperms       = [100];                                                                                        % % number of permutations
    z.CLpeak_num   = [3];                                                                                          % % number of clusterPeaks to report
    z.CLpeak_dist  = [2];                                                                                          % % minum distance between clusterPeaks
    z.OR_cmap      = 'isoFuchsia'%'YlOrRd_flip';                                                                                % % cmap of signif. OddsRatio-map for plotting
    z.OR_range     = [1  5];                                                                                      % % intensity range of OddsRatio-map for plotting
    z.isparfor     = [1];	% use pararellel processing {0|1} ; default: [1] 
    plot_uncorrected=1;
    xstat_chisquare(0,z);
end



% ==============================================
%%   using angiomask
% ===============================================
cf;clear
pastudy='H:\Daten-2\Imaging\AG_Harms\2024_Stefanie_ORC1\d7_postMCAO';
groupfile=fullfile(pastudy,'animal_groups_d7.xlsx');
 
cd(pastudy);
antcb('close');
ant; antcb('load',fullfile(pastudy,'proj_d7.m')); drawnow;
antcb('close');
% blocksize x hthresh
pars=[...
    5   0.001
    0   0.001
    5   0.05
    0   0.05
    ];
for i=1:size(pars,1)
    z=[];
    z.image        = { 'x_c_angiomask.nii' };                                                                       % % binary image to make statistic on
    z.groupfile    = groupfile;     % % groupfile(excelfile) with animmals and group
    z.atlas        = '';                                                                                           % % nifti-atlas, if empty the default template-atlas is used
    z.outdir       = '';                                                                                           % % output-dir, if empty the default results-folder is used as upper dir
    z.suffix       = '_v2';                                                                                           % % add suffix-string to final output-dir
    z.useUnionMask = [1];                                                                                          % % [1] use union of all image-files as mask, [0] use AVGTmask from templates-dir
    z.hthresh      = pars(i,2);%[0.05];                                                                                      % % high-threshold such as 0.05
    z.blocksize    = pars(i,1) ;%blocksize(i);%[5];                                                                                          % % if value above 0 use block-shuffling approach (less conservative), must be integer
    z.nperms       = [5000];                                                                                        % % number of permutations
    z.isparfor             = [1];             % % use pararellel processing {0|1} ; default: [1]
    % %  ---CLUSTER-PEAKS---
    z.CLpeak_num           = [3];             % % number of peaks per signif. cluster to report
    z.CLpeak_dist          = [2];             % % minimum distance between clusterPeaks
    % ---PLOT OPTIONS---
    z.OR_cmap              = 'isoFuchsia';    % % used colormap of overlay, ie. to plot the OddsRatio-map
    z.OR_range             = [1  5];          % % intensity range of OddsRatio-map for plotting
    z.plot_uncorrected     = [1];             % % additionally create+display the uncorrected image
    z.OR_cmap_uncorrected  = 'winterFLIP';    % % uncorrected image: colormap of overlay for plotting
    z.OR_range_uncorrected = [1  5];          % % uncorrected image: intensity range for plotting
    xstat_chisquare(0,z); 
end


%% #################################################
%  registration to standardspace
% estimation

%   EXAMPLES to batch the warping step
%   [1]: perform all tasks, using the mouse dirs as defined in "dirs"-cell array, automatic preregistration
   xwarp3('batch','mdirs',dirs,'task',[1:4],'autoreg',1)
%   [2] same.., but onle mice previously highlighted in the ANT listbox will be processed
   xwarp3('batch','task',[1:4],'autoreg',1)
%   [3] USING PARALLEL-COMPUTATION
   xwarp3('batch','task',[1:2],'autoreg',1,'parfor',1)
 
%% #################################################
%  registration to standardspace
% apply transformation to other images:

%   doelastix(direction, [], files  ,interpx ,'local' );
%   arg1:  direction .. which direction to warp [1]to allen [-1] to native space
%   arg2:  voxresolution--> leave it empty
%   arg3: files --> cell with nifti files to warp
%   arg4: interpolation order [0,1,2,3] for NN, linear, 2nd order, 3rd order (spline)
%   arg5: apply additional rigid body transformation (calculated beforehand) ..use 'local' to use the local parameters
%   example:
      files={'O:\harms1\harms3_lesionfill\dat\s20150505SM02_1_x_x\lesion_64.nii'
      'O:\harms1\harms3_lesionfill\dat\s20150505SM03_1_x_x\lesion_64.nii'
      'O:\harms1\harms3_lesionfill\dat\s20150505SM09_1_x_x\lesion_64.nii'}
      doelastix(1   , [],      files                      ,3 ,'local' );

%% #################################################
%  registration to standardspace
% Stepwise registration of exvivo MRI data
% PROBLEM:
% Brains were stored in PBS (phosphate-buffered saline), which produces a
% very bright outer embedding signal in TurboRARE images due to long T2
% relaxation (high free-water content). This can interfere with the
% skull-stripping step used during the initial registration stage.
% WORKFLOW FOR FAILED SKULL-STRIPPING CASES:
% (1a) Run registration step 1 (initialization) for failed animals using:
%      usePriorskullstrip = 9
%      Inspect the results using the HTML-INITIALIZATION page.
% (1b) Re-run registration step 1 for the same failed animals using:
%      usePriorskullstrip = 6
%      Again, inspect the results using the HTML-INITIALIZATION page.
% (2) To ensure successful continuation of the pipeline:
%     Select all previously failed animals and run registration step 2
%     (COREGISTRATION).
%     Inspect results using the HTML-COREGISTRATION page.
% (3) Final processing:
%     Select all animals that passed steps 1 and 2, then run:
%     - Step 3: Segmentation
%     - Step 4: Warping

ant;antcb('load',fullfile(pwd,'proj_paul.m'))
 
% ==============================================
%% [1] do registration-step: 1  --> and inspect HTML-INITIALIZATION
% ===============================================
%% =====[1a  failed datasets: round-1]==========================================
cprintf('*[0 .5 0]',['SET  TYPE OF SKULLSTRIPPING'  '\n']);
antcb('set','wa.usePriorskullstrip',9);
drawnow;
idfailed=[1, 2, 4, 7, 8, 9, 13, 14, 16, 17, 18, 19, 20];
antcb('selectdirs',idfailed)
xwarp3('batch','task',[1],'autoreg',1,'parfor',0);
 
%% ======[1b failed datasets: round-2]=========================================
cprintf('*[0 .5 0]',['SET  TYPE OF SKULLSTRIPPING'  '\n']);
antcb('set','wa.usePriorskullstrip',6);
drawnow;
idfailed2=[13];
antcb('selectdirs',idfailed2);
xwarp3('batch','task',[1],'autoreg',1,'parfor',0);
 
% ==============================================
%% [2]  do registration-step: 2  --> and inspect HTML-COREGISTRATION
% ===============================================
idfailed=[1, 2, 4, 7, 8, 9, 13, 14, 16, 17, 18, 19, 20];
antcb('selectdirs',idfailed);
xwarp3('batch','task',[2],'autoreg',1,'parfor',1);
 
% ==============================================
%%  [3] do registration-steps: 3& 4 for all those anaimals 
%%  --> and inspect final HTML-WARPING
% ===============================================
idfailed=[1, 2, 4, 7, 8, 9, 13, 14, 16, 17, 18, 19, 20];
antcb('selectdirs',idfailed);
xwarp3('batch','task',[3:4],'autoreg',1,'parfor',1);
     
      
 
 
 
 
 

  
%% #################################################
% MPM
% Bruker import

% DISPLAY all Bruker-files from 'raw'-folder
w1=xbruker2nifti(fullfile(pwd,'raw'),0,[],[],'gui',0,'show',1);

% DISPLAY a list of Bruker files where the protocol name contains 'MPM_3D
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',1,'flt',{'protocol','MPM_3D'},...
    'paout',fullfile(pwd,'dat'),'ExpNo_File',1);

% IMPORT Bruker files where the protocol name contains 'MPM_3D
w2=xbruker2nifti(w1,0,[],[],'gui',0,'show',0,'flt',{'protocol','MPM_3D'},...
    'paout',fullfile(pwd,'dat'),'ExpNo_File',1);

%% #################################################
% MPM
% for RATs: make ventricle-mask for PD-normalization

% ==============================================
%%   make ventricle mask from ANO.nii for RATs
% ===============================================
cf;clear
pastudy=antcb('getstudypath');
patemp=fullfile(pastudy,'templates');
f1=fullfile(patemp,'ANO.nii');
[ha a]=rgetnii(f1);
fat=fullfile(patemp,'ANO.xlsx');
[~,~,b0]=xlsread(fat);
b0=xlsprunesheet(b0,1,1);
ix1=regexpi2(b0(:,1),'ventricular system');
ix2=regexpi2(b0(:,1),'ventricle');

iv=[ix1(:); ix2(:);];
ids=cell2mat(b0(iv,4)); %ids
ch=cell2mat(b0(iv,5)); %childs
ids=[ids(:); ch(:) ];
ids(isnan(ids))=[] ;%remove nan
m=zeros(size(a));
for i=1:length(ids)
    m=m+double(a==ids(i));
end
m=double(m>0);
%% errode mask
perode=2;%round(min(ha.dim)/20)  ;% approx 11
m2=imerode(m,ones(perode,perode,perode));
fo1=fullfile(pastudy,'mpm_ventriclemask.nii');
rsavenii(fo1,ha,m2);
showinfo2([' .ventricleMask for mpm'],fo1);
fref=fullfile(patemp,'AVGT.nii');
rmricron([],fref,fo1,1)





%% #################################################
% Baydiff
%% BayDiff Script: estimates microstructural diffusion parameters by Bayesian estimation 
%% written by Marco Reisert, Medical Physics, University Hospital Freiburg
%% Adapted from: H:\Daten-2\Imaging\AG_Paul_Brandt\code
% Prerequisites:
% - Antx project defined, transformation parameters to standard space (SS) has been estimated
% - DWI MRtrix pipeline has been executed, and MRtrix-DWI data have been backed up
%% steps                                                                                         
% [1] copy mif-files from animal's Backup-drive to respective dir in antx-study            
% [2] create temporary HPC-DIR, copy mif-files to HPC-DIR                
% [3] write mif2nii converter-script                                   
% [4] make HPC-starterscript (transfer+chmod script)                               
% [5] RUN starterscript on HPC (convert mif to nii and extract bvals/vec)  
% [6] check number of files                                            
% [7] transfer nii+bvals/bvec back to ANTx-study                      
% [8] run baydiff, make pngs&PPT                                       
% [9] merge summary-PPT                                                 
%[10] trafo badyiff maps to SS                                         
%[11] clean-up                                                         
% ===============================================
cf;clear;clc
%% ====[PLEASE SET/MODIFY PARAMETERS]===========================================
v.study      =antcb('getstudypath') ;% ANTx-study
v.pa_backup  ='H:\Daten-2\Imaging\BACKUP_DTI\AG_Penack_ICANS_test' ;% studypath containing the MIF-fil
v.pa_mainHPC ='X:\Imaging';  %HPC-main-DIR

v.bscale     =1; % BAYDIFF: EXVIVO a value between 2 -3D [2.77];   INVIVO:[1]
v.cleanup    =1; %cleanup; {0|1}
v.trafo2SS   =1; %trafo to standardSpace  ; {0|1}

%% ====internal===========================================
v.pa_baydiff ='D:\MATLAB\baydiff';             %baydiff-toolbox path path
v.miffile    =[   'dwi_den_unr_pre_pos.mif' ]; %used mif-file
v.prefix     ='bay';                           %filePrefix of resulting NIFTIs & PNGs
[~, v.studyname]=fileparts(v.study);
v.baydiffname=['baydiff_' v.studyname];  %temporary baydiff-folder on HPC

% ==============================================
%%   start
% ===============================================
cprintf('*[1 0 1]',['START BAYDIFF..DONE!'   '\n']);
timex=tic;
antcb('selectdirs','all');
% ==============================================
%% [1] copy mif-files from animal's Backup-drive to antx-study
% ===============================================
mdirs=antcb('getsubjects');
file=v.miffile;%[   'dwi_den_unr_pre_pos.mif' ];
for i=1:length(mdirs)
    pa_target=mdirs{i};
    [~,animal]=fileparts(pa_target);
    pa_source=(fullfile(v.pa_backup,'dat',animal,'mrtrix'));
    Fi1=fullfile(pa_source,file );
    if exist(Fi1)~=2; 
       disp([ animal ']' 'file not exist "' file  '"' ]);
    else
      Fo1=fullfile(pa_target,file )  ;
      copyfile(Fi1,Fo1,'f');
      showinfo2([' ..copied mif-file'],Fo1);
    end  
end
% ==============================================
%% [2] create temporary HPC-DIR, copy mif-files to HPC-dir
% ===============================================
v.pa_HPC    =fullfile( v.pa_mainHPC,v.baydiffname );
v.pa_HPC_dat=fullfile(v.pa_HPC,'dat');
try; rmdir(v.pa_HPC_dat,'s')          ;end  %remove dat-folder
try; delete(fullfile(v.pa_HPC,'*.sh')); end %delete shellscripts there
if exist(v.pa_HPC_dat)~=7
    mkdir(v.pa_HPC_dat);
end
mdirs=antcb('getsubjects');
for i=1:length(mdirs)
    pa=mdirs{i};
    [~,animal]=fileparts(pa);
    pout=fullfile(v.pa_HPC_dat, animal);
    if exist(pout)~=7
        mkdir(pout);
    end
    Fi1=fullfile(pa,file);
    Fo1=fullfile(pout,file);
    copyfile(Fi1,Fo1,'f');
    showinfo2([' ..mif-file copied to HPC'],Fo1);
end

% ==============================================
%%   [3] write mif2nii converter-script
% ===============================================
hz=...
    {
    '#!/bin/bash'
    'echo "Convert MIF to NIFTI and export FSL bvals/vecs"'
    '# Debug and exit on error'
%     'set -x'
%     'set -e'
    '# Self-aware script path'
    'SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"'
    'inputpath="$SCRIPT_DIR/dat"'
    '# Loop over each subject folder'
    'for subj_dir in "$inputpath"/*/; do'
    '    input="$subj_dir/dwi_den_unr_pre_pos.mif"'
    '    output="${input%.mif}.nii"'
    '    if [ -f "$input" ]; then'
    '        echo "Converting $input to $output"'
    '        mrconvert "$input" "$output" \'
    '            -export_grad_fsl "${input%.mif}_bvec.txt" "${input%.mif}_bval.txt" \'
    '            -force'
    '    else'
    '        echo "File $input not found in $subj_dir, skipping..."'
    '    fi'
    'done'
    'echo "All conversions complete!"'
    };

cprintf('*[0 .5 0]',['..write "mif2nii.sh"' '\n']);
so1=fullfile(v.pa_HPC,'mif2nii.sh' );
pwrite2file(so1,hz);
showinfo2([' ..writing mif2nii-script'],so1);

% ==============================================
%%   [4] make HPC-starterscript
% ===============================================
hx={...
 '#!/bin/bash'
 '#SBATCH --job-name=mif2nii'
 '#SBATCH --output=mif2nii.o        #FileName of output with %A(jobID) and %a(array-index);(alternative: .o%j)'
 '#SBATCH --error=mif2nii.e         #FileName of error with %A(jobID) and %a(array-index);alternative: .e%j)'
 '#SBATCH --partition=compute         # Specify partition name'
 '#SBATCH --nodes=1                   # Specify number of nodes'
 '#SBATCH --cpus-per-task=1          # Specify number of CPUs (cores) per task'
 '#SBATCH --mem=8G'
 '# Load MRtrix module if needed'
 'source /etc/profile.d/conda.sh                # Conda initialization in the bash shell'
 'conda activate /sc-projects/sc-proj-agtiermrt/Daten-2/condaEnvs/dtistuff        # Activate conda virtual environment'
 '# Run the conversion script'
 'bash /sc-projects/sc-proj-agtiermrt/Daten-2/Imaging/baydiff_AG_Penack_ICANS/mif2nii.sh'
 ['bash /sc-projects/sc-proj-agtiermrt/Daten-2/Imaging/' v.baydiffname  '/mif2nii.sh']
};
batchfilename=fullfile(v.pa_HPC,'batch_baydiff_mifvonvert.sh');
pwrite2file(batchfilename,hx);
showinfo2([' ..writing HPC-starterscript'],batchfilename);

% ==============================================
%%  [4.1] transfer batch-file to HPC
% via SSH/SFTP/SCP For Matlab (v2)-package
% ===============================================
[batchPath bathNameTmp batchExt]=fileparts(batchfilename);
batchName=[bathNameTmp batchExt];
% --------------------------------
% [4.1] get username and password
global mpw
if isempty(mpw)
    [p.login p.password] = logindlg('Title','HPC-cluster');
    mpw.login =p.login;
    mpw.password=p.password;
else
    p.login=mpw.login;
    p.password=mpw.password;
end
mpw.login =p.login;
mpw.password=p.password;
p.HPC_hostname='s-sc-frontend2.charite.de'; %rs.HPC_hostname;%
% --------------------------------
% [4.2] transfer batchfile
cmd=['rm ' batchName];%delete file
command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
msg=sftp_simple_put(p.HPC_hostname,p.login,p.password,batchName,'',batchPath);%transfer file
% --------------------------------
% [4.3] verify tranfer
cmd=['[ -f ' batchName  ' ] && echo "File exist" || echo "File does not exist"'];
command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
if strfind(strjoin(command_output,char(10)),'File exist')
    cprintf('*[0 .5 0]',['file "' batchName '" successfully transfered to HPC-cluster ' '\n']);
else
    cprintf('*[1 0 0]',['failed to transfer file "' batchName '" to HPC-cluster! ' '\n']);
end
% ===============================================
% [4.4] make executable
    % command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,['ls -la ' batchName]);
    cmd=['chmod +x ' batchName ';' ['ls -la ' batchName]  ];
    command_output = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
    if length(strfind(command_output{1}(1:10),'x'))>0
        cprintf('*[0 .5 0]',['file "' batchName '" now is executable  ' '\n']);
        disp([' info: ' strjoin(command_output,char(10))]);
    else
        cprintf('*[1 0 0]',['failed to make file "' batchName '" executable!  ' '\n']);
    end
% ==============================================
%%   [5] RUN starterscript on HPC (convert mif to nii and get bvals/vec)
% ===============================================
cprintf('*[0 .5 0]',['Running "' batchName '" !  ' '\n']);
cmd=['sbatch ' batchName ];
co = ssh2_simple_command(p.HPC_hostname,p.login,p.password,cmd);
pause(5);
dorun=1;
while dorun==1
    co = ssh2_simple_command(p.HPC_hostname,p.login,p.password,['squeue --me']);
    ix=regexpi2(co,'mif2nii');
    if ~isempty(ix)
        disp(char(co(ix)));
    else
        disp(char(co));
        disp('done');
        dorun=0;
    end
    pause(5);
end
% ==============================================
%% [6] check number of files
% ===============================================
fis = spm_select('FPListRec',v.pa_HPC_dat,'.*'); fis=cellstr(fis);
[~,fname,fext]=fileparts2(fis);
fname=cellfun(@(a,b){ [a  b]} ,fname,fext);
fname_uni=unique(fname);
t={};
[dirs] = spm_select('List',v.pa_HPC_dat,'dir');dirs=cellstr(dirs);
ndirs=size(dirs,1);
for i=1:length(fname_uni)
   cn=sum(strcmp(fname,fname_uni{i}) );
   t(i,:)={fname_uni{i} num2str(cn) num2str(ndirs)};
end
ht={'file' 'count' 'expected' };
cprintf('*[0 .5 0]',['files after conversion' '\n']);
disp(char(plog([],[ht;t],0,['mif2nifti-conversion, folders: '  num2str(ndirs) ])));
% ==============================================
%% [7]  transfer nii+bvals/bvec back to ANTx-study
% ===============================================
cprintf('*[0 .5 0]',['copy files back to ANTx-study' '\n']);
for i=1:length(mdirs)
   paT=mdirs{i} ;
   [~,animal]=fileparts(paT);
   paS=fullfile(v.pa_HPC_dat, animal);
   fi=spm_select('List',paS,'.*.nii|.*.txt'); fi=cellstr(fi);
   for j=1:length(fi)
       F1=fullfile(paT,fi{j});
      copyfile(  fullfile(paS,fi{j}),  F1 ,  'f') 
      showinfo2([ '  [' num2str(i) '] "' animal '" copied back'],F1);
   end
end
%% ==============================================
%%  [8] run baydiff, make pngs&PPT
%% ==============================================
addpath(v.pa_baydiff);% add path of BAYDIFF-tbx
fclose('all');
padat=fullfile(v.study,'dat');
[~,dwifile,dwifileext]=fileparts(v.miffile);
dwifile=[dwifile '.nii']  ;% 'dwi_den_unr_pre_pos.nii'
[fis] = spm_select('FPListRec',padat,[ '^' dwifile '$' ]);fis=cellstr(fis);
% bscale = 1    ; %invivo;  or bscale = 2.77 ; % exvivo a value between 2 -3D; invivo:[1]
bscale =v.bscale;
noise  = 1    ;
figure; imagesc; title('baydiff-dummy-figure'); %dummy figure 
for i=1:length(fis)
    [paout,fname]=fileparts(fis{i});
    [~,animal]=fileparts(paout);
    cprintf('*[1 0 1]',['BAYDIFF [' num2str(i) '] animal: ' animal   '\n']);
    F1=fullfile(paout,[fname '.nii']);
    F2=fullfile(paout,[fname '_bvec.txt']);
    F3=fullfile(paout,[fname '_bval.txt']);
    if all(  existn({ F1 F2 F3} )  ==2)==0;
        error(['some file not found']) ;
    end
    % ===============================================
    x = load_untouch_nii(F1);
    data.dwi=x.img;
    bvecs = importdata(F2);
    bvals = importdata(F3);
    t=[bvecs' bvals' ];
    % bval = round(t(:,4)/200)*200 /bscale;
    %bval = round(round(t(:,4)/200)*200 /bscale);
    bval=round(round(t(:,4),-2)/bscale);
    bvec  =t(:,1:3);
    if size(bvec,2)==3
        bvec=bvec';
        bval=bval(:)';
    end
    for k = 1:size(bval,2),
        gdir = bvec(:,k);
        gdir = gdir / (eps+norm(gdir));
        data.tensor(:,:,k) = gdir*gdir' *bval(k);
    end
    params = {'SNRthreshold',0,'reg',10^-9,'nt',10^5,'force_retraining',...
        true,'noise',noise,'qspace','multishell','includeb0',false};
    [est,model] = baydiff(data,params{:});
    z = x;
    for k = 1:length(model.parameter_names') %6,
       % out =fullfile(paout, ['r_' pnum(k,3) '__' model.parameter_names{k} '.nii']);
        out =fullfile(paout, [v.prefix pnum(k,3) '_' model.parameter_names{k} '.nii']);
        z.img = est(:,:,:,k);
        z.hdr.dime.dim(5)=1;
        save_untouch_nii(z,out);
        showinfo2('.. nifti',out);
    end
    % ==============================================
    % make PNG of middle slice plot for all imgs
    % ===============================================
    warning off;    fclose('all');
    disp('..writing pngs');
    papng=fullfile(paout,'baydiff_png');
    try; delete(fullfile(papng,'*')) ; end
    try; rmdir(papng,'s'); end
    if exist(papng)~=7; mkdir(papng); end
    for k=1:length(model.parameter_names');
        fo1 =fullfile(paout, [v.prefix pnum(k,3) '_' model.parameter_names{k} '.nii']);
        [~,imgname]=fileparts(fo1);
        hs=spm_vol(fo1);
        [d ds]=getslices(fo1,1,[round(hs.dim(3)./2)],[],0 );
        fo2=fullfile(papng,[imgname '.png'] );
        hf = figure('Visible', 'off');
        imagesc(d);    colormap(gray);
        c = colorbar;  %    ylabel(c, 'Values');
        set(gca, 'FontSize', 10,'fontweight','bold');
        axis tight; axis off;
        title(imgname,'fontsize',12,'fontweight','bold','interpreter','none');
        drawnow;
        savePNG(fo2,'bgtransp',1,'saveres',100, 'hf', hf,'info',0);
        close(hf);
    end
    % ==============================================
    % make PPT
    % ===============================================
    paimg =papng;
    pptfile =fullfile(paout,['baydiff_' animal '.pptx']);
    titlem  =['BAYDIFF [' num2str(i) '] ' animal  ];
    %[pngs]   = spm_select('FPList',paimg,'^r.*.png');    pngs=cellstr(pngs);
     [pngs]   = spm_select('FPList',paimg,['^' v.prefix  '.*.png']);    pngs=cellstr(pngs);
    tx      ={['path: '  paimg ]};
    
    nimg_per_page  =6;           %number of images per plot
    imgIDXpage     =unique([1:nimg_per_page:length(pngs) length(pngs)+1 ]);
    for k=1:length(imgIDXpage)-1
        if k==1; doc='new'; else; doc='add'; end
        img_perslice=pngs([imgIDXpage(k):imgIDXpage(k+1)-1]);
        img2ppt(paout,img_perslice, pptfile,'size','A4','doc',doc,...
            'crop',0,'gap',[0.1 .1 ],'columns',2,'xy',[.3 1.5 ],'wh',[ 10 nan],...
            'title',titlem,'Tha','center','Tfs',15,'Tcol',[0 0 0],'Tbgcol',[1 .8 0],...
            'text',tx,'tfs',6,'txy',[0 28],'tbgcol',[1 1 1],'disp',0);
    end
    showinfo2('.. PPT',pptfile);
end

% ==============================================
%%  [9] merge summary-PPT
% ===============================================
% thisstudy=(fileparts(padat));
odir=fullfile(v.study,'results','baydiff');
if exist(odir)~=7; mkdir(odir); end
pptfile2=fullfile(odir,'baydiff_results.pptx');

pptfiles = spm_select('FPListRec',padat,'^baydiff.*.pptx');
pptfiles=cellstr(pptfiles);
pptfiles=natsort(pptfiles);
pptmerge(pptfile2,pptfiles);
% ==============================================
%%  [10] trafo badyiff maps to SS
% ===============================================
if v.trafo2SS==1
    cprintf('*[0 .5 0]',['trafo to SS'   '\n']);
    fis = spm_select('FPListRec',fullfile(v.study,'dat'),['^' v.prefix '.*.nii$'   ]); fis=cellstr(fis);
    [~,fname,fext]=fileparts2(fis);
    fname=cellfun(@(a,b){ [a  b]} ,fname,fext);
    files2SS=unique(fname);
    doelastix(1  , [],      files2SS ,1 ,'local');
end
% ==============================================
%%  [11] clean-up
% ===============================================
if v.cleanup==1
    if exist(v.pa_HPC)==7
        rmdir(v.pa_HPC,'s'); %delete HPC-converter dir
        xrename(0,v.miffile, '','del'); %delete ANTx-mif-file
    end
end
% ==============================================
%%   done
% ===============================================
cprintf('*[1 0 1]',['BAYDIFF..DONE! (ET: ' sprintf('%2.2fmin',toc(timex)/60) ')'   '\n']);

%% #################################################
% Baydiff
% copy files, transform to SS, region-wise parameter readout (older)

 
 
%% ==============================================
%% copy Baydiff-invovo/exvivo images from source folders to target folders
%% than transform those images from targetfolders to standardspace(SS), 
%% than do region-wise parameter readout (via xgetlabels4)
%% ===============================================
 
%% ==============================================
%%  [1] setup
%% ===============================================
cf;clear all
v.updir='H:\Daten-2\Imaging\AG_Paul_Brandt' ;% upper dir with several studies
cd(v.updir);
 
 
t1={...%'subdir-source'   'subdir'-target'                  'proj-file in target'
    'baydiff_exvivo'      '2024_Cuprizone_Exvivo_MPM_DTI'   'proj_2024_exvivo.m'
    'baydiff_invivo'      '2024_Cuprizone_invivo_MPM_DTI'   'proj_invivo.m'
    };
 
%% ==============================================
%%  [2] COPY BAYDIFF-DATA
%% ===============================================
cprintf('*[1 .5 1]',['copying files'  '\n']);
for k=1:size(t1,1)
    paS=fullfile(v.updir, t1{k,1} ,'dat'   );
    paT=fullfile(v.updir, t1{k,2} ,'dat'   );
    
    [dirs] = spm_select('List',paS,'dir'); dS=cellstr(dirs);
    [dirs] = spm_select('List',paT,'dir'); dT=cellstr(dirs);
    
    if sum(ismember(dS,dT))~=length(dS)
        error('some anmimals are missing');
    end
    for j=1:length(dS)
        disp(['...copying:[' num2str(k) '-' num2str(j) '/' num2str(length(dS))  '] ' dS{j}]);
        mdirS=fullfile( paS,  dS{j});
        mdirT=fullfile( paT,  dS{j});
        [fi] = spm_select('List',mdirS,'^r_\d\d\d__.*.nii');
        fi=cellstr(fi);
        fS=stradd(fi, [mdirS filesep],1);
        fT=stradd(fi, [mdirT filesep],1);
        copyfilem(fS,fT);
        showinfo2('check targetDIr: ' ,mdirT);
    end
end
 
%% ==============================================
%%  [3] load project and warp images to SS
%% ===============================================
cprintf('*[1 .5 1]',['trafo files to SS'  '\n']);
fi={
    'r_001__Dax_intra.nii'
    'r_002__Dax_extra.nii'
    'r_003__Drad_extra.nii'
    'r_004__v_intra.nii'
    'r_005__v_csf.nii'
    'r_006__v_extra.nii'
    'r_007__microADC.nii'
    'r_008__microAx.nii'
    'r_009__microRd.nii'
    'r_010__microFA.nii'
    'r_011__p2.nii'
    'r_012__SNR.nii'
    };
for k=1:size(t1,1)
    pastudy= fullfile(v.updir, t1{k,2}) ;
    projfile=fullfile(pastudy, t1{k,3} );
    cd(pastudy);
    antcb('load',projfile);
    antcb('selectdirs','all'); %for all animals
    doelastix(1   , [],      fi   ,1 ,'local' ); % warp to SS (arg1 is [1]) arg-4 is [1]..using linear interpolation
end
%% ==============================================
%%  [4] get anatomical labels
%% ===============================================
cprintf('*[1 .5 1]',['get anatomical labels'  '\n']);
 
z=[];
z.files        ='##';% #FILLED LATER                                                                    % % files used for calculation
z.masks        ='';     % % <optional> corresponding maskfiles (order is irrelevant)or mask from templates folder                                                                                     % % The hemispher mask in "other space". IMPORTANT ONLY IF "SPACE"-PARAMER IS SET TO "other">
z.atlas        = 'ANO.nii';                                                                                  % % select atlas here (default: ANO.nii), atlas has to be the standard space atlas
z.space        = 'standard';                                                                                 % % use images from "standard","native" or "other" space
z.hemisphere   = 'both';                                                                                     % % hemisphere used: "left","right","both" (united)  or "seperate" (left and right separated)
z.threshold    = '';                                                                                         % % lower intensity threshold value (values >=threshold will be excluded); leave field empty when using a mask
z.fileNameOut  = '##'% #FILLED LATER                                                                         % % <optional> specific name of the output-file. EMPTY FIELD: use timestamp+paramter for file name
z.format       = '.xlsx';                                                                                    % % select output-format: default: ".xlsx"; other formats: ".mat" ".csv" ".csv|tab" "csv|space"  "csv|bar"  ".txt|tab" ".txt|space",".txt|bar"                                                                                       % % max of values (intensities) within anatomical region
 
fi2=stradd(fi,'x_',1); % using files in SS  
for k=1:size(t1,1)
    pastudy= fullfile(v.updir, t1{k,2}) ;
    projfile=fullfile(pastudy, t1{k,3} );
    cd(pastudy);
    antcb('load',projfile);
    antcb('selectdirs','all'); %for all animals
    %antcb('selectdirs',1); %for first animal only
    for i=1:length(fi2)
        z.files        =fi2{i} ;
        [~, shortname] =fileparts(z.files);
        outfile        =[ 'AL_baydiff_' shortname ];
        z.fileNameOut  =outfile;
        xgetlabels4(0,z);
    end
end
 
 
%% #################################################
% MRE
% 3D rigid + slice-wise 2D magnitude-to-t2.nii registration

% batch_coregAVMAG_v2.m
% Important: use this script AFTER (!!!) registration of 't2.nii' (native space) to
% standard space (ABA). I.e. first registration of t2.nii to template/atlas, than apply this script
% steps:
% [1] replace header of a file,
% [2] transform brainmaks from standard space to native space
% [3] mask 't2.nii' by brainmask ('ix_AVGTmask.nii')
% [4] rigid register 'avmag.nii' to 't2masked.nii'
% [5] 2D-slice-wise NONLINEAR REGISDTRATION, using 't2masked.nii' as reference
% [6] create HTML to check registration (see checks-folder)
% original script-name: "batch_coregAVMAG_v2.m"

clear
timex=tic;
antcb('load','proj.m')
% antcb('selectdirs',{'MMRE_wheelrunning2_m405_05032019'})

%% ================================================================
%% [0] PRESELECT FOLDERS
%% ================================================================
% mydirs={
%     %     '20260916_sl_baseline_FTY_R7_5208_MREDTI'
%     %     '20260916_sl_baseline_FTY_R7_5210_MREDTI'
%     %     '20260916_sl_baseline_FTY_R7_5211_MREDTI'
%     %     '20260916_sl_baseline_FTY_R7_5212_MREDTI'
%     '20260917_sl_baseline_FTY_R7_5203_MREDTI'
%     %     '20260917_sl_baseline_FTY_R7_5204_MREDTI'
%     %     '20260917_sl_baseline_FTY_R7_5205_MREDTI'
%     %     '20260917_sl_baseline_FTY_R7_5206_MREDTI'
%     %     '20260917_sl_baseline_FTY_R7_5207_MREDTI'
%     %     '20260916_sl_baseline_FTY_R7_5209_MREDTI'
%     };
%% =====[or use indexbased selection ]===============
mydirs=[1:10];
% mydirs=2
antcb('selectdirs',mydirs); %select this animals

%% ==============================================
%%  [1]  replace Header 'cMap.nii'
%% ===============================================
mdirs=antcb('getsubjects'); % get selected animals

z=[];
z.files =  {...
    'cMap.nii' 	'cMap_replacedHDR.nii' 	'rHDR:'
    'avmag.nii' ''   	                    'ref'  };
xrename(0,z.files(:,1),z.files(:,2),z.files(:,3));

%% ================================================================
%% [2] transform brainmaks from standard space to native space
%% ================================================================
doelastix(-1   , [],      {'AVGTmask.nii'}                      ,0 ,'local' );

%% =====================================================
%% [3] mask 't2.nii' by brainmask ('ix_AVGTmask.nii')
%% =====================================================
z=[];
z.niftis     = {'ix_AVGTmask.nii'      % %  << select IMAGE(S) from animal-DIRs to manipulate
    't2.nii' };
z.niftis_ext = { '' };                  % %  << select external IMAGE(S). Images not from animal-Dirs
z.evalstring = '@i1.*@i2';              % % string to evaluate->see help
z.outName    = 't2masked.nii';          % % outputname: <string><cell> or  use "@xxx" to use the prefix "xx", otherwise define N-outputNames
z.outDir     = 'local';                 % % <<select the output directory:  ["local"] refers to local mouseDir
xcalc(0,z);


%% ==============================================
%%  [4] rigid register 'avmag.nii' to 't2masked.nii'
%% ===============================================
FILES1={'avmag.nii' 'cMap_replacedHDR.nii'};
z=[];
z.TASK          = '[100] noSPMregistration, only elastix';                                  % % Task to perform (display before/after and or register)
z.targetImg1    = { 't2masked.nii' };                                                             % % target image [t1], (static/reference image)
z.sourceImg1    = { 'avmag.nii' };                                                          % % source image [t2], (moved image)
z.sourceImgNum1 = [1];                                                                      % % if sourceImg has 4 dims use this imageNumber  --> sourceImg(:,:,:,sourceImgNum)
z.applyImg1     = { 'cMap_replacedHDR.nii' };                                               % % images on which the transformation is applied (do not select the sourceIMG again!)                                                                                                        % % smoothing to apply to 256x256 joint histogram
z.centerering   = [0];                                                                      % % make copy of targetIMG & set origin to "center" ,than apply centeringTRafo to all coregistered images,
z.reslicing     = [1];                                                                      % % reslice images,  [0] no, do not reslice, [1] reslice to target Image (targetImg1)
z.interpOrder   = 'auto';                                                                   % % interpolation order [0]nearest neighbour, [1] trilinear interpolation, ["auto"] to autodetect interpolation order
z.prefix        = 'r';                                                                      % % file prefix for the new resliced volume (if empty, overwrite the soureIMG  )
z.warping       = [0];                                                                      % % USE ELASTIX, example..do subsequent nonlinear warping [0|1],
%z.warpParamfile = { which('trafoeuler6_mi.txt') };     % % parameterfile used for warping
z.warpParamfile = { which('trafoeuler5.txt') };     % % parameterfile used for warping z.warpParamfile = { which('trafoeuler5.txt') ; which('Par0025affine.txt') };     % % parameterfile used for warping
% z.warpParamfile = { which('trafoeuler7_mi.txt') };     % % parameterfile used for warping
z.warpPrefix    = 'rc_';                                                                     % % prefix out the output file after warping (if empty, it will overwrite the output of the previously affine registered file)
z.cleanup       = [1];                                                                      % % remove interim steps                                                                                                                                                                       % % images on which the transformation is applied (do not select the sourceIMG again!)
xcoreg(0,z);

antcb('del',{'^c_avmag.nii','^c_cMap_replacedHDR.nii','^c_t2masked.nii'}); %delete unnecessary files


%% =====================================================
%% [5] 2D-slice-wise NONLINEAR REGISDTRATION, using
%%  't2masked.nii' as reference
%% =====================================================
FILES2=stradd(FILES1,'rc_',1);
tic
z=[];
z.refIMG            = { 't2masked.nii' };        % % (<<) SELECT REFERENCE IMAGE (example: t2.nii)
z.sourceIMG         = FILES2(1); % ## modif ##    { 'rc_avgmap3.nii' };     % % (<<) SELECT IMAGE to calculate the transformation
z.applyIMG          = FILES2(2); % ## modif ##   { 'rc_cmap3.nii' };              % % (<<) SELECT 1/more IMAGES to apply transformation, (if empty sourceIMG is transformed

z.prefix                    = 'p';                               % % this prefix is used for the output file >>[prefix+"name of applyIMG"]
z.pfileSet                  = [  3  ];                               % % set of parameterfiles {1,2}, [1] default; [2] experimental (faster)
z.rigid                     = [0];                               % % do rigid transformation
z.affine                    = [0];                               % % do affine transformation
z.bspline                   = [1];                               % % do b-spline transformation
z.slicemode                 = 'fast';                            % % ["all"] all slices or ["fast"] only brain related slices
z.fast_brainPerSlice_thresh = [2];                               % % [slicemode "fast" only]: threshold (percent) of brain voxels per slice, slices with less brain voxels will not be warped but replaced with the original slice
z.skullstrip_refIMG         = [0];                               % % perform warpin on the skullstripped reference image
z.InterpOrder               = [0];                               % % InterpolationOrder: [0]nearest neighbor, [1]trilinear interpolation, [3]cubic
z.xyresolution              = 'ref';                             % % Final XY-resolution: "ref" from refIMG, "source" from sourceIMG
z.preserveIntensity         = [0];                               % % preserve intensity: [0] no, [1] preserve min-max-range [2] preserve mean+SD
z.sliceAssign               = 'auto';                            % % Slice-to-slice assigment of refIMG & sourceIMG: "auto" use image information; otherwise specify as pairwise vector/matrix such as [15 1] or [15 1; 16 2]
z.reslice2refIMG            = [1];                               % % force to match dimensions of refImage
z.createMask                = [1];                               % % create binary MaskImage  [ used slices contain "1"-elements; filename: "newfilename+_mask"]
z.isparallel                = [0];                               % % parallel processing over animals: [0]no,[1]yes
z.verbose                   = [2];                               % % verbosity level in command window: [0]no info,[1]some info,[2] more info in CMD-window
z.cleanup                   = [1];                               % % remove unnecessary data
z.keepFolder                = [0];                               % % keeps local 2d-elastix folder
xregister2d(0,z);
toc

antcb('del',{'^prc_.*mask.nii'}); %delete unecessary files

%% =====================================================
%% [6] create HTML to check registration (see checks-folder)
%% =====================================================
z=[];
z.backgroundImg = { 't2.nii' };                                                                % % [SELECT] Background/reference image (a single file)
z.overlayImg    = { 'prc_avmag.nii' };                                                                 % % [SELECT] Image to overlay (multiple files possible)
z.outputPath    = '';     % % [SELECT] Outputpath: path to write HTMLfiles and image-folder. Best way: create a new folder "checks" in the study-folder )
z.outputstring  = '';                                                                            % % optional Output string added (suffix) to the HTML-filename and image-directory
z.slices        = 'n20';                                                                           % % SLICE-SELECTION: Use (1.) "n"+NUMBER: number of slices to plot or (2.) a single number, which plots every nth. image
z.dim           = [1];                                                                           % % Dimension to plot {1,2,3}: In standard-space this is: {1}transversal,{2}coronal,{3}sagital
z.size          = [400];                                                                         % % Image size in HTML file (in pixels)
z.grid          = [1];                                                                           % % Show line grid on top of image {0,1}
z.gridspace     = [20];                                                                          % % Space between grid lines (in pixels)
z.gridcolor     = [1  1 1];                                                                     % % Grid color
z.plots         = [1  1  1];                                                                     % % images to plot [toggleImg BGimg FGimg], example [1 1 1] plot all three
z.cmapB         = 'gray';                                                                        % % <optional> specify BG-color; otherwise leave empty
%z.cmapF         = 'distinguishable_colors(100,{"w","k"})';  %'cardiac.lut';                                                                 % % <optional> specify FG-color; otherwise leave empty
z.cmapF         = 'cbrewer("qual","Set1",100)';  %'cardiac.lut';
% z.cmapF         = 'jet';  %'cardiac.lut';
z.showFusedIMG  = [1];                                                                           % % <optional> show the fused image
z.sliceadjust   = [1];                                                                           % % intensity adjust slices separately; [0]no; [1]yes
xcheckreghtml(0,z);

%% ===============================================
cprintf('*[1 0 1]',['DONE (' sprintf(['ETA: %4.2f min'],toc(timex)/60)  ')'  '\n']);



 





%% #################################################
% regexp
% Pattern to match required files and exclude '_UNCOR_'
pattern = '^p(?!.*_UNCOR_).*\.png$';

% Get a list of all files in the directory
files = dir(fullfile(folder, '*.png'));

% Filter files based on the regular expression
filtered_files = {files.name};
matches = regexp(filtered_files, pattern, 'match');


% find files starting with 'c_VFA_' and ending with '\.nii$' but don't contain 'post' 
% not matching: negative lookahead: ((?!post).)*)
'^c_VFA_((?!post).)*\.nii$'
regexpi2(q,'^c_VFA_((?!post).)*.nii$')

% find files starting with 'c_VFA_', followed by a digit and ending with '\.nii$'
regexpi2(q,'^c_VFA_T1_map_\d.*.\.nii$')


%% #################################################
% cellfun
% remove paths from fullpath-filelist
filenameOnlyList = cellfun(@(x) x(max(strfind(x, filesep))+1:end), cellList, 'UniformOutput', false);

%  check which elements of B contain any element of A as a substring (not exact match) 
A = {'cat', 'dog'};
B = {'bigdoghouse', 'wildcat123', 'mouse'};
matches = cellfun(@(b) any(cellfun(@(a) ~isempty(strfind(b,a)), A)), B);
B(matches)   % {'bigdoghouse', 'wildcat123'}





%% #################################################
% forgotten things
% error: create hyperlink to a specific line (use in function/scripts not directly in cmd-window)

%save below lines to function or saved script before running!
st= dbstack('-completenames');  % full stack info
stf=st(find(strcmp({st.name},mfilename)));
disp(['ERROR in file: <a href="matlab:gol(' num2str(stf.line) ')">' [ stf.name '.m  >> line-' num2str(stf.line) '' ] '</a>']);

%set debugger  at specifc line
dbstop in xcalc.m at 334
%set debugger  inside specif subfunction
dbstop in xcalc.m at calcit
 
 
%% #################################################
% forgotten things
% check space of drive   

% path='x:\'
path='c:\'
 f = java.io.File(path);
    freeBytes = f.getUsableSpace();     % Query usable space (in bytes)
    freeGB=freeBytes / 2^30      % Convert to GB
 
%% #################################################
% forgotten things
% diverse

% remove path of multiple files (incl. subfolders/misc.paths)    
% files_only = cellfun(@(f) [fileparts(f) ''], files, 'uni', 0);    
files_only = cellfun(@(f) f(regexp(f,'[^\\/]+$'):end), files, 'uni', 0);

%% ===============================================

  % find matching lines in  multiple cells
    idx = find(contains(lines, str)); % > matlab>1016
    idx = find(~cellfun(@isempty, strfind(lines, str)));



%% ===============================================
% test  a function inside script
a=[rand(5,5)]
b=myfun(a,'velocity');
disp(b);

function b=myfun(a,tit)
   b= mean(a,1);
   fg,imagesc(a); title(tit); colorbar
end



%% #################################################
% windows-10 server
% logoff session by ID

% 1. List all active sessions
  qwinsta
% 2. Use the session ID (here ID is 2) from the previous output
  logoff 2

% 3. if [2.] is not working, forcefully reset (terminate) a session)
  rwinsta 2
  









  
