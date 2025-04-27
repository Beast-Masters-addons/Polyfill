-- LibStub is a simple versioning stub meant for use in Libraries.  http://www.wowace.com/wiki/LibStub for more info
-- LibStub is hereby placed in the Public Domain Credits: Kaelten, Cladhaire, ckknight, Mikk, Ammo, Nevcairiel, joshborke'
-- This is a custom version to avoid loading incompatible addons
local LIBSTUB_MAJOR, LIBSTUB_MINOR = "LibStub", 3  -- Version bump to make sure this version is preferred
local LibStub = _G[LIBSTUB_MAJOR]
local max_version = _G['LibStubMaxVersion']


if not LibStub or LibStub.minor < LIBSTUB_MINOR then
    LibStub = LibStub or { libs = {}, minors = {} }
    _G[LIBSTUB_MAJOR] = LibStub
    LibStub.minor = LIBSTUB_MINOR

    function LibStub:NewLibrary(major, minor)
        if not max_version[major] then
            print(('Version limit not set for %s %d'):format(major, minor))
        end

        if max_version[major] and minor > max_version[major] then
            --print(('Minor version %d of %s is above %d, do not register'):format(minor, major, max_version[major]))
            return
        end

        assert(type(major) == "string", "Bad argument #2 to `NewLibrary' (string expected)")
        minor = assert(tonumber(strmatch(minor, "%d+")), "Minor version must either be a number or contain a number.")

        local oldminor = self.minors[major]
        if oldminor and oldminor >= minor then
            return nil
        end
        self.minors[major], self.libs[major] = minor, self.libs[major] or {}
        return self.libs[major], oldminor
    end

    function LibStub:GetLibrary(major, silent)
        --print('Custom LibStub get', major)
        if not self.libs[major] and not silent then
            error(("Cannot find a library instance of %q."):format(tostring(major)), 2)
        end
        return self.libs[major], self.minors[major]
    end

    function LibStub:IterateLibraries()
        return pairs(self.libs)
    end
    setmetatable(LibStub, { __call = LibStub.GetLibrary })
end
