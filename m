Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408352;
	b=gDYKoMRCmIbVjmrH7nUE+gdnyLn8mm4GH8Wzestv2zqWpT256ubE1jljYdjcGUVhlknu
	 8U+9yHhgwhduJ3sVsJLvYXW1mQ5/v9M8Vww1F2iB8hleZTL9vsFdNM9ohHkaAaxG3JQTX
	 awaGQfxPPTCFkx/C0MXChB3+QHtRCB4TckyKhnYXnVMmpkkAstuMUYzbI5n7uH+1mgOks
	 Rqt22Qb1gv4U6dwCPi5knzEmiZY+3cTo8GzWZebmxJr6UHCUr8Dprj+ThJA/mxLwgOVFH
	 fpkS5v6F6iacVv+GfVd+Al3ATyyZ97XCMhFppnZgwRzcPdSKbdboeelFYD4q88z4Nsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408352;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=k8WlGM200wRsyd8Prvh1vW86kW8YIT6aR+KvTmbFeBs=;
	b=JRzeThR0JxGcKnSgV/5WgzCcGfwXXMITfMjyq7+PfQiq4fuKwtU0R2Cn6jCiXN7glWLR
	 sdf3BHEd0CQA//odpumNaf3CHB0Q/F8vTySNTc9HIBzzekpP3id2tZzyM1wbUGSGsGg4U
	 KGTQ4pEPaZtj+ZKUUMokoiusbihS6m5A8h7k4JY98FneC+vhcROLH9y28Woxop9Mz6LyW
	 1Xwl+v34XZuD5pIs4UtQSFY81qp/UiGjCTkyxCYxfnsHKseKxs7LKFwHK+6PSepLVACrk
	 WE+Cl12YB5K7eSk32+F35xZvsBlvoVDDUa5L3J48HyKNUEY4I/w6klfC+izBBmGFOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByPOF2VK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E3D606A32D;
	Fri,  4 Dec 2026 18:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByPOF2VK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 128E61F00936;
	Fri,  4 Dec 2026 18:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408351;
	bh=k8WlGM200wRsyd8Prvh1vW86kW8YIT6aR+KvTmbFeBs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ByPOF2VKN7X4eiQJ9MshTnPOo7YQfNd9a3CtqptXdapBZVf8NCOW4JXt6GfQNG8Ji
	 HXc4jcAEquiM8l4tCUxh3Y5Fib0V4iImEPZkhLZFg4mAecX/W5oz1l7MuskkaXpElq
	 TYyRJoI/1qAtw5SEveChldYJKMQogA1wPERk0aGhwjDt0QsJrwdF/S60n+Af+aCesc
	 ADMSwZxmhNFtSrq7y09BSs3vVZaEvpZ4uF23urqPT9Mp+PwHBo7sRBm8ZRo8jkfaLX
	 H6k6Wvh2R1rf7u8227OQkVDzFsJu1+jqgHkJzBKY7kFQpPh5JV5nDW34et0oYvei3W
	 vhLwpzQKU7dRg==
Date: Fri, 4 Dec 2026 18:19:07 +0000
From: Mark Brown <broonie@kernel.org>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 1/4] selftests: vDSO: vdso_test_abi: Also test ALARM
 clocks
Message-ID: <d786c1fc-b987-456f-8de2-a28e3f1df8e0@sirena.org.uk>
References: <20261110-vdso-alarm-clocks-v3-0-8f3c0c5b5a11@weissschuh.net>
 <20261110-vdso-alarm-clocks-v3-1-8f3c0c5b5a11@weissschuh.net>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="MD9dY68n1E2aWWhg"
Content-Disposition: inline
In-Reply-To: <20261110-vdso-alarm-clocks-v3-1-8f3c0c5b5a11@weissschuh.net>
X-Cookie: Use only as directed.


--MD9dY68n1E2aWWhg
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 10, 2026 at 01:19:32PM +0000, Thomas Wei=DFschuh wrote:
> Extend the tests to also handle CLOCK_REALTIME_ALARM and
> CLOCK_BOOTTIME_ALARM. These are currently not handled by the vDSO,
> so will fall through to the system call and succeed.
>=20
> The tests will become useful when the vDSO will start handling these
> clocks in later patches.

FWIW these tests are failing on at least Raspberry Pi 4:

# ok 7 # SKIP __kernel_clock_gettime64 CLOCK_REALTIME_ALARM
# # The syscall resolution is 281474584329421 0
# not ok 8 __kernel_clock_getres CLOCK_REALTIME_ALARM

# ok 15 # SKIP __kernel_clock_gettime64 CLOCK_BOOTTIME_ALARM
# # The syscall resolution is 281474584329421 0
# not ok 16 __kernel_clock_getres CLOCK_BOOTTIME_ALARM

which is causing the top level vDSO ABI test to fail, bisection
identified that it was adding the test so it's a preexisting issue or
some issue with the test that happens to manifest on these clocks.

Full log: https://lava.sirena.org.uk/scheduler/job/320649#L6888

Bisect:

# bad: [29beb21c21ada7207692b2d69fc58dcd15dab6e9] Add linux-next specific f=
iles for 20261204
# good: [424d82264d1b3f15766eaa2723d27afbbd7eaeb1] Merge branch 'for-linux-=
next-fixes' of https://gitlab.freedesktop.org/drm/misc/kernel.git
# good: [31f25184fa85ac925f287e9857914fd9d05deec5] Merge branch 'timers/cor=
e' into timers/merge, to aid CI testing
# good: [fd53edfed1fe74298d47a958de6635389c4e79ff] timers/migration: Read j=
iffies only when the migrator walk needs it
# good: [a877a3089b96ac0f7f8aa65a05ae5a441dbae1a5] vdso/datapage: Correct t=
he vdso_timestamp kernel-doc
# good: [689868cc2af9cae9a4eff90eadf5726bdc20cd82] vdso/gettimeofday: Repla=
ce the clock_data array with regular members
git bisect start '29beb21c21ada7207692b2d69fc58dcd15dab6e9' '424d82264d1b3f=
15766eaa2723d27afbbd7eaeb1' '31f25184fa85ac925f287e9857914fd9d05deec5' 'fd5=
3edfed1fe74298d47a958de6635389c4e79ff' 'a877a3089b96ac0f7f8aa65a05ae5a441db=
ae1a5' '689868cc2af9cae9a4eff90eadf5726bdc20cd82'
# test job: [31f25184fa85ac925f287e9857914fd9d05deec5] https://lava.sirena.=
org.uk/scheduler/job/320558
# test job: [fd53edfed1fe74298d47a958de6635389c4e79ff] https://lava.sirena.=
org.uk/scheduler/job/320482
# test job: [a877a3089b96ac0f7f8aa65a05ae5a441dbae1a5] https://lava.sirena.=
org.uk/scheduler/job/320825
# test job: [689868cc2af9cae9a4eff90eadf5726bdc20cd82] https://lava.sirena.=
org.uk/scheduler/job/320757
# test job: [29beb21c21ada7207692b2d69fc58dcd15dab6e9] https://lava.sirena.=
org.uk/scheduler/job/335765
# bad: [29beb21c21ada7207692b2d69fc58dcd15dab6e9] Add linux-next specific f=
iles for 20261204
git bisect bad 29beb21c21ada7207692b2d69fc58dcd15dab6e9
# test job: [f73ba17fefc23f848ce829bd5f1684207bb935b2] https://lava.sirena.=
org.uk/scheduler/job/320412
# bad: [f73ba17fefc23f848ce829bd5f1684207bb935b2] Merge branch 'timers/vdso=
' into timers/merge, to resolve conflict
git bisect bad f73ba17fefc23f848ce829bd5f1684207bb935b2
# test job: [befb4225588c93796054be49dc589c20ad848ce5] https://lava.sirena.=
org.uk/scheduler/job/320649
# bad: [befb4225588c93796054be49dc589c20ad848ce5] selftests: vDSO: vdso_tes=
t_abi: Also test ALARM clocks
git bisect bad befb4225588c93796054be49dc589c20ad848ce5
# first bad commit: [befb4225588c93796054be49dc589c20ad848ce5] selftests: v=
DSO: vdso_test_abi: Also test ALARM clocks
# test job: [308b373c295853b367a42b6f62df0ab2007065e2] https://lava.sirena.=
org.uk/scheduler/job/323240
# bad: [308b373c295853b367a42b6f62df0ab2007065e2] vdso: Add alarmclock supp=
ort infrastructure
git bisect bad 308b373c295853b367a42b6f62df0ab2007065e2
# test job: [befb4225588c93796054be49dc589c20ad848ce5] https://lava.sirena.=
org.uk/scheduler/job/320649
# bad: [befb4225588c93796054be49dc589c20ad848ce5] selftests: vDSO: vdso_tes=
t_abi: Also test ALARM clocks
git bisect bad befb4225588c93796054be49dc589c20ad848ce5
# first bad commit: [befb4225588c93796054be49dc589c20ad848ce5] selftests: v=
DSO: vdso_test_abi: Also test ALARM clocks

--MD9dY68n1E2aWWhg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsTBBoACgkQJNaLcl1U
h9Cf7gf/VvyxLbV9UR2yW/NbckXuSVCB/ATZOqVsm4H4SlHYbW7SQ3juiNk1++y9
4EjoubZF7bGgW8fgQCwTMrV+24EGcXI9aBlnOcHH2Mrh6MJhZ+3n148TDuSPg2dP
0G6rNFa23ECwVtACXW00A6UBgIMWAyAdWfwHn+8fGWfuikM8Pw1T4/uBgA1Y0Ip7
fOJrBsHa3nx8OGd8h3fAX8tugpmIJCwBX+ZqRFLfEc6Ybui5wEuEWWUXwqQ0n2Dy
6r3+kN4+Cv4bVyl4h+Ngjy5huNrxioqjfOgc2zYrHFz3GhDPXHyQSJTFPOs+uyak
gFdleOIk2Au5B7jTK0Zq0PzQg51Gkw==
=MiaG
-----END PGP SIGNATURE-----

--MD9dY68n1E2aWWhg--
