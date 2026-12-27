Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382619;
	b=l5Ue4f7URaWiodk3aLCxVdN/gBaQesoVkgJV8yBw31EIWJTISyZyCHxK2jy9WL3q4heB
	 PXUBS9M5R/5uTvMCCq8P2LPOiwqqKD9uJWJdDZCc7DuWcadgHOb9TotBmoLwUy7L0L7Xp
	 3zc4WI+OfYfHskvxfQzqWrnY1PQ8wN8kq2kHDzjgWXqjZLlSGCy+ASZTTeYzp/HIEeq4H
	 rvqnXF4BdnTHsVDrXLiQvPfd5J57VtZ0YZpUaFgmYhNhzqXzAj0l9DBWClPmoteyge4je
	 7Cdjz0iSfjYKSlx9ZG3nFqizwSkgxsb1AUnlraloDZ93dQ5lGa99iV4x4DBo+gO/IGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382619;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EfX6EbffV6OZZdanjaoArICE2bLtaNlKixAA3Fk/1jE=;
	b=FOTj4PtqG1Ay8hejfGq5InTBTZM/sy/1J4Kpi09W2NenSP+OxC1vj4OcEYsZdr+2bRWJ
	 +JS2+wLmL+C7PDZ8BadcVFU1h2yB6FQxo8D5gS0LmTGgwgitHKfVaPx+YXvwsHBGOnnzE
	 xVF0qdJNxvtwVBfCfa0KsLKNV9MIeAig+XfWk+4Jcjlvotl0B4mar8G1LasMMCD4FLXb+
	 SzHgqiX/AmTKFkRcSv/XxaCsSrV4eubU5cQ0rosjF990JUHbMUcUmsXJPm6cOmm4BubeO
	 RpCfV3pRtIgsVXDdKkxgETwny52UWAPsv2oL+kPD/iH6/jumcMcBmHDIlGmwI4Z1Mfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=ifiwgHjV;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41A0606A31A;
	Sun, 27 Dec 2026 14:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=ifiwgHjV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798382616;
	bh=oMYa1tyyYbGckjKl1zM0OqwnjfPj2ODirLkBp3MjClE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ifiwgHjV1t7F8txLBaOZPP3i/YJn9FHZgYOzpIlhS9Fg7gbBcJow4v0bclbgkhKuD
	 pnVjLVKGlsdrwBnu91BMwv7VMUNZpT90uN+gvHx9+maUm2Ml/Mfpil55VQn092y085
	 iQXl4xqBp1H6CsHBKrchRk7TDdrSOGk9NIDLQoB0=
Date: Sun, 27 Dec 2026 15:43:36 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no
 digits
Message-ID: <e73ec308-f91b-4c6f-8113-94ba98167c8e@message-id.t-8ch.de>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224072826.255416-1-danishkhateeb03@gmail.com>

On 2026-12-24 12:58:25+0530, Danish Khateeb wrote:
> If there is nothing to convert, strtol() has to set endptr to the start
> of the string, but nolibc leaves it after any whitespace and sign. A
> caller that compares the two to detect this gets it wrong.
> 
> A "0x" without a hex digit after it is also skipped completely, although
> only the "0" is part of the number.
> 
> Fixes: 0cf24d36bb27 ("tools/nolibc: implement strtol() and friends")
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
> 
> Notes:
>     Tested with nolibc-test under qemu-user on x86_64, i386, arm64, arm,
>     ppc64, s390x, riscv32 and m68k with GCC, and on x86_64 and arm64 with
>     clang. The new tests also pass with glibc.
>     
>     This applies cleanly together with Thomas' pending overflow fix:
>     https://lore.kernel.org/all/20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net/
>     
>     An LLM was used to help with this patch.
> 
>  tools/include/nolibc/stdlib.h                | 8 ++++++--
>  tools/testing/selftests/nolibc/nolibc-test.c | 3 +++
>  2 files changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
> index cccb8922bde7..c9785ad9fe84 100644
> --- a/tools/include/nolibc/stdlib.h
> +++ b/tools/include/nolibc/stdlib.h
> @@ -441,6 +441,7 @@ char *u64toa(uint64_t in)
>  static __attribute__((unused))
>  uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_limit, uintmax_t upper_limit)
>  {
> +	const char *start = nptr, *digits = nptr;

The initialization of digits can be dropped if a failed base check
returns directly. endptr does not actually need to be set if the base is
invalid. Could you add a preparatory commit for that?
(Also base 1 is invalid and should be rejected)

>  	const char signed_ = lower_limit != 0;
>  	unsigned char neg = 0, overflow = 0;
>  	uintmax_t val = 0, limit, old_val;
> @@ -467,16 +468,17 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
>  		limit = upper_limit;
>  
>  	if ((base == 0 || base == 16) &&
> -	    (strncmp(nptr, "0x", 2) == 0 || strncmp(nptr, "0X", 2) == 0)) {
> +	    (strncmp(nptr, "0x", 2) == 0 || strncmp(nptr, "0X", 2) == 0) &&
> +	    isxdigit(nptr[2])) {
>  		base = 16;
>  		nptr += 2;
>  	} else if (base == 0 && strncmp(nptr, "0", 1) == 0) {
>  		base = 8;
> -		nptr += 1;

Can we get some new tests for octal parsing, to make sure this continues
working? Maybe as a first commit.

>  	} else if (base == 0) {
>  		base = 10;
>  	}
>  
> +	digits = nptr;
>  	while (*nptr) {
>  		c = *nptr;
>  
> @@ -506,6 +508,8 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
>  		SET_ERRNO(ERANGE);
>  		val = limit;
>  	}
> +	if (nptr == digits)
> +		nptr = start;
>  	if (endptr)
>  		*endptr = (char *)nptr;
>  	return neg ? -val : val;
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index a924d53260fd..da008684de3d 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -2115,6 +2115,9 @@ int run_stdlib(int min, int max)
>  		CASE_TEST(strtol_hex_ff);           EXPECT_STRTOX(1, strtol, "ff", 16, 255, -1, 0); break;
>  		CASE_TEST(strtol_hex_prefix);       EXPECT_STRTOX(1, strtol, "0xFF", 16, 255, -1, 0); break;
>  		CASE_TEST(strtol_trailer);          EXPECT_STRTOX(1, strtol, "35foo", 10, 35, 2, 0); break;
> +		CASE_TEST(strtol_no_digits);        EXPECT_STRTOX(1, strtol, " -foo", 10, 0, 0, 0); break;

This testcase fails on musl. The test should be fine, but it should be
skipped on !(musl || nolibc).

> +		CASE_TEST(strtol_hex_no_digits);    EXPECT_STRTOX(1, strtol, "0xg", 16, 0, 1, 0); break;
> +		CASE_TEST(strtol_zero_auto);        EXPECT_STRTOX(1, strtol, "0", 0, 0, -1, 0); break;
>  		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
>  		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
>  		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
> 
> base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
> -- 
> 2.98.0
> 
