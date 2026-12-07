%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Class ``mphil-cam-dissertation''
%%
%% Written by George Williams (ghw28@cam.ac.uk)
%%
%% Adapted from ``cam-thesis'' by Jean Martina, Rok Strnisa and Matej Urbas
%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%%     Based on MPhil Population Health Sciences Dissertation Guidelines
%%
%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Class identification.
%%
%%%%%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mphil-cam-dissertation}[2026/11/23 University of Cambridge MPhil Population Health Sciences dissertation class]

% This just separates messages in the compiler log files.
\typeout{}
\typeout{***********************************************}
\typeout{***********************************************}
\typeout{}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% MPhil PHS dissertation guidelines.
%%
%% 15k word limit (including tables and footnotes, excluding appendices, %% bib, photos, diagrams).
%%
%% Vancouver referencing style required.
%%
%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Package option (see README.md).
%%
%% These options can be provided within square brackets of the `documentclass' command.
%%
%%%%%

% toc / notoc - include/omit the table of contents in \frontmatter
\newif\ifcam@toc\cam@toctrue
\DeclareOption{toc}{\cam@toctrue}
\DeclareOption{notoc}{\cam@tocfalse}

% loflot - include/omit the lists of figures and tables in \frontmatter
\newif\ifcam@loflot\cam@loflottrue
\DeclareOption{loflot}{\cam@loflottrue}
\DeclareOption{noloflot}{\cam@loflotfalse}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Using report class as base.
%%
%%%%%
\PassOptionsToClass{a4paper,12pt,oneside,openany}{report} % This uses 'openany', which is optimal for online reading. If you are printing and binding your dissertation, you will want to switch to 'openright'.
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax
\LoadClass{report}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% For consistent vertical spacing
%%
%%%%%
\raggedbottom

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Additional packages, and their options.
%%
%%%%%
\RequirePackage{graphicx}           % Required for the UC Logo (on the title page)
\RequirePackage{calc}               % Used for calculating margins and laying out the title page
\RequirePackage{setspace}      	    % Used for selecting single or onehalf line spacing.
\RequirePackage{microtype}          % Improvement of general text appearance

% Hyperref package for hyperlinks, with borders omitted.
    \RequirePackage[
        pdffitwindow=true,
        pdfpagelabels=true,
        colorlinks=false,
        pdfborder={0 0 0},
        pdfusetitle=true
    ]{hyperref}

\RequirePackage[all]{hypcap}        % Fixes links to floats (must be included after hyperref).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Page margins (adapted from ``cam-thesis'' for online viewing).
%%
%%%%%

% Setting the offsets to 'zero' (LaTeX calculates offsets 1in from the left and upper edges of the page) makes the calculation of margins a bit easier.
\setlength{\hoffset}{-1in}
\setlength{\voffset}{-1in}

\newlength{\cam@topmargin}
\newlength{\cam@bottommargin}

%% Calculate and set the margins properly (with parameters that actually have some meaning for everyday thesis writers).
%%
%% @param	1	odd side margin (inner margin).
%% @param	2	even side margin (outer margin).
%% @param	3	top margin.
%% @param	4	bottom margin.
\DeclareRobustCommand{\cam@calcpaperdims}[4]{%
% MARGINS
% 'Top margin' is the distance between the top of the text and the top of the page.
% 'Bottom margin' is the distance between the bottom of the footer (the page number) and the bottom of the page.
\setlength{\oddsidemargin}{#1}        % inner margin
\setlength{\evensidemargin}{#2}       % outer margin
\setlength{\cam@topmargin}{#3}        % top margin        (the distance from the top of the page to the top of the body text -- the header is located between)
\setlength{\cam@bottommargin}{#4}     % bottom margin     (the distance from the bottom of the page to the bottom of the body text -- the footer is located between)
% Horizontal spacing
\setlength{\textwidth}{\paperwidth-#1-#2}     % text takes the remaining width (210 - inner - outer)

\setlength{\marginparwidth}{\evensidemargin-8mm} % the margin only has 'outer' space available, so we have to make it a bit thinner.
\setlength{\marginparsep}{3mm}

% Vertical spacing
\setlength{\headheight}{5mm}      % The height of the box where the heading text lives
\setlength{\headsep}{5mm}         % The distance between the heading and the top of the text
\setlength{\topmargin}{#3-\headheight-\headsep}

\setlength{\textheight}{\paperheight-#3-1.7\cam@bottommargin}   % text takes the remaining height (297 - top margin - bottom margin)
\setlength{\footskip}{.7\cam@bottommargin} % The distance from the bottom of the text to the bottom of the footer
}
% Center the text block (equal left/right margins) You may want to alter these if binding, I have adapted them from the original.
\cam@calcpaperdims{25mm}{25mm}{25mm}{25mm}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Line spacing
%%
%%%%%
% Double spacing (no spacing requirements AFAIK so feel free to change).
\doublespacing%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Variable definitions and default values: these variables should be defined by
%% the user (somewhere in the preamble). For example, to put the abstract into
%% the thesis, the thesis writer should type the following somewhere in the
%% preamble (before the `\begin{document}` or `\frontmatter` commands are
%% called):
%%
%%      \abstract{This is my abstract.}
%%
%% See below (in the comments starting with 'DOCVAR: ') for a list of all
% variables
%%
%%%%%

% DOCVAR: wordcount (The word count is shown on the title page.)
% If \wordcount{...} is not provided, the word-count line is omitted.
\newif\ifcam@wordcount\cam@wordcountfalse
\newcommand{\@wordcount}{}
\newcommand{\wordcount}[1]{\renewcommand{\@wordcount}{#1}\cam@wordcounttrue}

% DOCVAR: submissiondate (The date of the submission of this thesis. If the
% submission date is provided, it will be printed on the title page)
\newif\ifcam@submissiondate\cam@submissiondatefalse
\newcommand{\@submissiondate}{}
\newcommand{\submissiondate}[1]{\renewcommand{\@submissiondate}{#1}\cam@submissiondatetrue}

% DOCVAR: submissionnotice (The submission notice is shown on the bottom of the
% title page.)
\newcommand{\@submissionnotice}{%

This dissertation is submitted in fulfilment of the requirements\\
for the degree of Master of Philosophy
}
\newcommand{\submissionnotice}[1]{\renewcommand{\@submissionnotice}{#1}}

% DOCVAR: coatofarms (The name of the file that contains the image of the
% college's coat of arms. If `coatofarms' is provided, it will be included in the
% title page (just below the author's name and above the name of the college).
\newif\ifcam@coatofarms\cam@coatofarmsfalse
\newcommand{\@coatofarms}{}
\newcommand{\coatofarms}[1]{\renewcommand{\@coatofarms}{#1}\cam@coatofarmstrue}

% DOCVAR: declaration (The text that will be inserted into the declaration of the
% thesis.)
\newcommand{\@declaration}{}
\newcommand{\declaration}[1]{\renewcommand{\@declaration}{#1}}

% DOCVAR: AI statement (The text that will be inserted into the AI statement of the
% thesis.)
\newcommand{\@aistatement}{}
\newcommand{\aistatement}[1]{\renewcommand{\@aistatement}{#1}}

% DOCVAR: statement of length (The text that will be inserted into the statement of length.)
\newcommand{\@statementoflength}{}
\newcommand{\statementoflength}[1]{\renewcommand{\@statementoflength}{#1}}


% DOCVAR: abstract (The text that will be inserted into the abstract of the
% thesis.)
\newcommand{\@abstract}{}
\renewcommand{\abstract}[1]{\renewcommand{\@abstract}{#1}}

% DOCVAR: acknowledgements (The text that will be inserted into the
% acknowledgments of the thesis.)
\newcommand{\@acknowledgements}{}
\newcommand{\acknowledgements}[1]{\renewcommand{\@acknowledgements}{#1}}

% DOCVAR: self-assessment (The text that will be inserted into the
% aelf-assessment section of the thesis.)
\newcommand{\@selfassess}{}
\newcommand{\selfassess}[1]{\renewcommand{\@selfassess}{#1}}

% DOCVAR: college (The name of the thesis writer's college, which will appear
% just below their name.)
\newcommand{\@college}{}
\newcommand{\college}[1]{\renewcommand{\@college}{#1}}

% DOCVAR: table of contents
\newcommand{\@toc}{}
\newcommand{\toc}[1]{\renewcommand{\@toc}{#1}}

% DOCVAR: keywords (These keywords will appear in the PDF meta-information
% called `pdfkeywords`.)
\newcommand{\@keywords}{}
\newcommand{\keywords}[1]{\renewcommand{\@keywords}{#1}}

% DOCVAR: subjectline (This subject will appear in the PDF meta-information
% called `pdfsubject`.)
\newcommand{\@subjectline}{}
\newcommand{\subjectline}[1]{\renewcommand{\@subjectline}{#1}}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Chapter and section numbering
%%
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{3}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Front matter
%%
%%%%%
\newcommand{\frontmatter}{

\pagestyle{empty}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Title page components
%%
%%%%%
%% LOGO box
\newlength{\cam@logorightnudge}
\setlength{\cam@logorightnudge}{-0.5\paperwidth+12mm}
\newsavebox{\cam@logo}
\begin{lrbox}{\cam@logo}
\hspace*{\cam@logorightnudge}\includegraphics[width=73mm]{CoatsofArms/CUni}
\end{lrbox}

%% THESIS TITLE box
\newsavebox{\cam@title}
\begin{lrbox}{\cam@title}
    \begin{minipage}[c][\height][c]{.98\textwidth}
        \begin{center}
			\Huge%				
				\bfseries%
			{\@title{}}%
		\end{center}
    \end{minipage}
\end{lrbox}

%% COATOFARMS box (optional):
\ifcam@coatofarms%
    \newsavebox{\cam@coatofarmsbox}
    \begin{lrbox}{\cam@coatofarmsbox}
    \includegraphics[height=20mm]{\@coatofarms}
    \end{lrbox}
\fi

%% AUTHOR&COLLEGE box
\newsavebox{\cam@authorcollege}
\begin{lrbox}{\cam@authorcollege}
    \begin{minipage}[c][\height][c]{.98\textwidth}
        \begin{center}
        {\large \@author{}~\\[1ex]}
        \ifcam@coatofarms%
            \vspace{2mm}{\usebox{\cam@coatofarmsbox}}\\
        \fi
        \@college{}
        \end{center}
    \end{minipage}
\end{lrbox}

%% WORDCOUNT box
\newsavebox{\cam@wordcount}
\begin{lrbox}{\cam@wordcount}
\begin{minipage}[c][\height][c]{.98\textwidth}
        \begin{center}
        \ifcam@wordcount{}
        Word Count: \@wordcount{}
        \fi
        \end{center}
    \end{minipage}
\end{lrbox}

%% DATE box
\newsavebox{\cam@submissiondate}
\begin{lrbox}{\cam@submissiondate}
\begin{minipage}[c][\height][c]{.98\textwidth}
        \begin{center}
        \ifcam@submissiondate
            \today
            \fi
        \end{center}
    \end{minipage}
\end{lrbox}

%% SUBMISSION NOTICE box
\newsavebox{\cam@submitnotice}
\begin{lrbox}{\cam@submitnotice}
    \begin{minipage}[c][\height][c]{.98\textwidth}
        \begin{center}
            \@submissionnotice{}
        \end{center}
    \end{minipage}
\end{lrbox}

% Now calculate the exact free vertical space
\newlength{\cam@titlepagevspace}
\setlength{\cam@titlepagevspace}{\textheight%
	-\totalheightof{\usebox{\cam@logo}}%
	-\totalheightof{\usebox{\cam@submitnotice}}%
	-\totalheightof{\usebox{\cam@authorcollege}}%
    -\totalheightof{\usebox{\cam@submissiondate}}%
    -\totalheightof{\usebox{\cam@submitnotice}}%
    -\totalheightof{\usebox{\cam@wordcount}}%
	-\totalheightof{\usebox{\cam@title}}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Title Page: Put the components (logo, title, author, college and submit
%% notice) onto the title page.
%%
%%%%%
\begin{center}
\vspace*{.03\cam@titlepagevspace}  % 0.03 (Top margin buffer)
{\usebox{\cam@logo}}\par
\vspace{.25\cam@titlepagevspace}   % 0.25 (Logo -> Title)
{\usebox{\cam@title}}\par
\vspace{.11\cam@titlepagevspace}   % 0.12 (Title -> Author/College)
{\usebox{\cam@authorcollege}}\par
\vspace{.25\cam@titlepagevspace}   % 0.26 (Author/College -> Word Count)
{\usebox{\cam@wordcount}}\par
\vspace{.11\cam@titlepagevspace}   % 0.10 (Word Count -> Date)
{\usebox{\cam@submissiondate}}\par
\vspace{.25\cam@titlepagevspace}   % 0.24 (Date -> Submit Notice)
{\usebox{\cam@submitnotice}}
\end{center}
\hypersetup{pdfsubject={\@subjectline},pdfkeywords={\@keywords}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Declaration
%%
\pagebreak
\chapter*{Declaration}
\thispagestyle{empty}
\@declaration{}
\section*{Statement on use of Generative AI}
\@aistatement{}
\section*{Statement of Length}
\@statementoflength{}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Acknowledgements
%%
%%%%%
\chapter*{Acknowledgements}
\thispagestyle{empty}
\@acknowledgements{}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Self-assessment sheet (optional)
%%
%%%%%
\chapter*{Self-assessment sheet}
\thispagestyle{empty}
\@selfassess{}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Abstract
%%
%%%%%
\chapter*{Abstract}
\thispagestyle{empty}
\@abstract{}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Table of contents, figures and symbols.
%%
%%%%%
% The following command prevents the page number to be displayed on the first page of the TOC.
\ifcam@toc
\addtocontents{toc}{\protect\thispagestyle{empty}}
\pagestyle{empty}
\tableofcontents{}
\else
\fi

%% Lists of figures and tables
\ifcam@loflot
\listoffigures {\protect\thispagestyle{empty}}
\listoftables {\protect\thispagestyle{empty}}
\pagestyle{empty}
\else
\fi

\cleardoublepage
\pagestyle{plain}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%% EOF: mphil-cam-dissertation.cls