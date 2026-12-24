Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110499;
	b=FLVxY2z6IFnPi2c+dc9MH22qij6j/MDrQAojauxquHW2kCgZ6LXw1jR2mJhr6/hYamaZ
	 jplG6f7KHHpNLpoxXvNhcfob4oiu7l31UBvcNAngLrrUsesRMK1YWMhYEr4jzXhEfcrXy
	 yH54guQzAVvBl3QDHxyddhKeopr3UKdGMlxyVejzX44u7WmstaKlJ7jh/o/FCOzOy0xc2
	 VVGMO11Z1lYCauuLi3cNpI6fykswsCV1Ko97s81y/9M7IU7gmHUeggyzQFXPbBVkAcuib
	 7LCug3MrYciiXgtJloJnjhSl3IrtMEKwVI1G15AEPOfaladFrLLyvv3vTHvbG0r9hDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UBHC1YKvGAZ3GgGe6cvse0X7L3UAehPdtbMjj+iAzGQ=;
	b=sZHSbvRiWIOunaFrY20Oao86WvbnGDLoxnv08ZpzeyUaThI1H6ktHvnUlg1gsZDe7Nwl
	 48Bqb/Sp/l8Cblfb3yCCr4UVLMyI6Ag7Ra7ekI7jXr6Hops28AKq4WyKkopsOQsqgh+da
	 yh+T90XxeHGhkZE94AdD5hGg8mJfdagjyoR520SxPpOjlnDPkApvolvThv/ktAJs9JJA9
	 G5wLIsbI1tvmmPj/gaR7InqC2C50sEbfL8hP7IkF3Elr5bv6xyedUP7hMyZYLxEKRmvot
	 myykJVFGf6uirI0GN/HIFgyLINwTMx4PA+vC9vl50LG+I7nKgsC5F/L3GpDOSTZKY6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x01+PIxy;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D12606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 11:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x01+PIxy
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1541470f8f.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 03:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798110497; x=1798715297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UBHC1YKvGAZ3GgGe6cvse0X7L3UAehPdtbMjj+iAzGQ=;
        b=x01+PIxyRhMs329AJYmRhbsXazIm7U565BD2A46IcGybo/DTfjOu65waEaDAQvbSfk
         ce5MF0ymhqmqBzozbr2M2+aOhoAwqF9nXrNbWdzrq3OKsendTIJDHhCEyF4QzbZWRjKA
         7bZngPlbDI1fpRMCYeR77RdvyYavJCYIUHYT9lez3Px8TQUn/ScgBWhqfYIEjPbgq8Nv
         x5U22Wu3DIQiZ3bIdl8WkNuEIOlLf5Q+5EHUVVORdmzWnO0MzU0vZnXWMjRVrmfXzPKj
         XN5pHtVqLwkvV3fC9UZbkY4JRIxwMH9WlLdNWUpqkBbZDHkumFCchOvBKZM1FBzWCDUv
         sysg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110497; x=1798715297;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBHC1YKvGAZ3GgGe6cvse0X7L3UAehPdtbMjj+iAzGQ=;
        b=kErOYw1Ng8fJGwtI9x9Yr74cSp+2tlsCpPT95JC95pVMuEEP9n/qizqKDW8OS0Jwca
         4KQRq04SDX4imZhzI1uTm479Jr4FGKsvpaj/XFOMG6Wb7xqP8dFSGXDLf2QvgcXxyPVb
         ikYMybJ0Lw7te5gcPqhOaOGzmCiTCnZV6vwcaAG+LVLJR8z7hlzgOahqNmnQs00DakYe
         pr6WXPkU66SLzE8jFxEZCqi/d4EP4Ahj7BURLXXSUZNt6AOwjoxYhMBMEq3RWPhFeBDv
         S6ZzsN5mjAg+PRIZVEIIrxArW95BJQ38lnWmsm3XXovutHDZuTWn2Q3v0i7PxbkSAapK
         rmGQ==
X-Forwarded-Encrypted: i=1; AL+hErFgcTYmCrWcFuZZjiyYxvqpEa34bxbbfydzU4VcUcZGVN3viONhy1SaGj8LeiFYJOn7VID7/WGreTMSk/M6nWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlF2UWLa+ZHyuTcnMooPda0Ap48BUNavBxgNlttJMZMKVW7pK1
	OdVqaZt7wuB4xU73XFt1Td6k38Hsmnib6gOY+nz3qiS7tRAH3ArdygG0
X-Gm-Gg: AZFdTZenmWOkZ1SZt5KBHe7TxXPBw9O7pvwoZk8uPk40sDp7o2or4Y8Im7TKAMx/rc9
	kC17O9wYacbvRLHioJeUTV0mTomZiNnCm+amp1BG7nslxAO/Q2MEGA4F8zgX9a+vZlL6xIiMbmm
	W3xxaeFWKWDstYflcc0Cg3SZ6G4/lA8+Ml8X3avdt+SguRJWL6P0HRTwQ8xQbKlpyT6q35N8vjb
	owPeKHr/YWybVdRmc7BCwqs59xQY/JHsf/B9bKv21o1fS8EYcdTyoqKGW4vktxx87cJfMghR3ld
	mmghZnj9nBNcyBx/gGfd73EDLEKfrJElMZmC9lxmn5gwlVnJ5Dnrt/wdrnK6YbX9pi7CKd6ryQA
	b4pJ8NMA3b7zBhtj1MI6olkL+DxdyFl0o1dOxYaPalgzz5WvKGnwuU3j0rizpUhZe889k3Ihz8L
	uCeC6UX8FGJOBk3Kx8JMLk0ZbfsCu6mQL6wVi2N0b/z0S9uOR/FmQZurV/TR+eMnL7gl+H2xIDb
	ntFLFM18BWt3y3uC/08FlyAQMLrjT9uD8lTp/ZxMkXDnRmQmJDlP5r1gbtTE5GGpW7AU0qq9ob/
	Mai3mnmwXV9rtJ7reRll0dKLRWdEQ9Sn3k3hLpcNw6C4AQ/AvQW3MWfA8FYQvmmK8qrqxLegvHm
	eBTTBsQ==
X-Received: by 2002:a05:6000:4387:b0:4ef:f93c:85e8 with SMTP id ffacd0b85a97d-4effbcc81abmr13885109f8f.26.1798110497465;
        Thu, 24 Dec 2026 03:08:17 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cceeb6sm34817189f8f.49.2026.12.24.03.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:08:17 -0800 (PST)
Date: Thu, 24 Dec 2026 11:08:15 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no
 digits
Message-ID: <20261224110815.3d13a9fa@pumpkin>
In-Reply-To: <20261224072826.255416-1-danishkhateeb03@gmail.com>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 12:58:25 +0530
Danish Khateeb <danishkhateeb03@gmail.com> wrote:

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

Not this patch, but do all these strncmp() get inlined and reduced to
simple comparisons?
Otherwise the code might be better something like:
	if (nptr[0] == '0') {
		if ((base == 0 || base == 16) && nptr[1] == 'x' && isxdigit(nptr[2])) {
			base = 16;
			nptr += 2;
		} else if (base == 0) {
			base = 8;
			nptr++;
		}
	}
	if (base == 0)
		base = 10;

(Untested because I'm on holiday with only email access)

David

>  		base = 8;
> -		nptr += 1;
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
> +		CASE_TEST(strtol_hex_no_digits);    EXPECT_STRTOX(1, strtol, "0xg", 16, 0, 1, 0); break;
> +		CASE_TEST(strtol_zero_auto);        EXPECT_STRTOX(1, strtol, "0", 0, 0, -1, 0); break;
>  		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
>  		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
>  		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
> 
> base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2

