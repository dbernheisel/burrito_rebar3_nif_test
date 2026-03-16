#include <erl_nif.h>
#include <string.h>

#ifdef PLATFORM_DARWIN
static const char* PLATFORM = "darwin";
#elif defined(PLATFORM_LINUX)
static const char* PLATFORM = "linux";
#elif defined(PLATFORM_WINDOWS)
static const char* PLATFORM = "windows";
#else
static const char* PLATFORM = "unknown";
#endif

#ifdef ARCH_64BIT
static const char* ARCH = "64bit";
#else
static const char* ARCH = "32bit";
#endif

static ERL_NIF_TERM
platform(ErlNifEnv* env, int argc, const ERL_NIF_TERM argv[])
{
    return enif_make_string(env, PLATFORM, ERL_NIF_LATIN1);
}

static ERL_NIF_TERM
arch(ErlNifEnv* env, int argc, const ERL_NIF_TERM argv[])
{
    return enif_make_string(env, ARCH, ERL_NIF_LATIN1);
}

static ERL_NIF_TERM
echo(ErlNifEnv* env, int argc, const ERL_NIF_TERM argv[])
{
    if (argc != 1) {
        return enif_make_badarg(env);
    }
    return argv[0];
}

static ErlNifFunc nif_funcs[] = {
    {"platform", 0, platform},
    {"arch", 0, arch},
    {"echo", 1, echo}
};

ERL_NIF_INIT(test_nif, nif_funcs, NULL, NULL, NULL, NULL)
