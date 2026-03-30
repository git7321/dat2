#ifndef _GETOPT_H
#define _GETOPT_H

#ifdef	__cplusplus
extern "C" {
#endif

extern int	 opterr;
extern int	 optind;
extern int	 optopt;
extern char	*optarg;

extern int __cdecl getopt(int, char **, char*);

#ifdef	__cplusplus
}
#endif

#endif /* _GETOPT_H */
