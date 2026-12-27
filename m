Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382998;
	b=DDPId5dCc9qpZjXuaQoBakDfN99o7myO+wGYS9SrdOjdUFHs9fFmFDs6/RND5/SHOinR
	 NLg/ddFMvFkXph7s26rOWq8iM4IYe1ewtl1mBficirMJgQKTiQgncczHkEZ3xjFhovwHd
	 R9z1RYAXwTIxO/uve/t1lXVnj2Y+esJ6vCAnewox0QcV2CENhStA+8B70sA+t2aOHF4IL
	 UEmFlUqd/pB5pOh+aXCOPdIzSDV6k58GWWfVx8Ps6KCM1d4m14axz/4Fyvj9ctBCzgbJr
	 ASQ2vEgUvTo7N3iSacw2CxaxXvoaFPY50P522v3pYvgkkZDlGpvwebhbkdxkEe1nQVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382998;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hMzfy9oMBTEf0PFyzEaTt/sDFLtKOdUzC+5WHmZcDLg=;
	b=xfDhIllgVk0wo+YFbnRSJIrpELBskfUe6Ornq0JrLRzin5CX3OK6lGLUGPgvPyQy3svw
	 e2Dn5438KeBPLK9D5n5uS4VdjZ3CLMz1CKgoe2e5lOEVsApMdLJfxRdEr3RNkudQESDA/
	 /rzYX2kFhyYgDrKi5Y2e77Uz4PvFjnksXySDYojhmB2HvQOcAsinflWbFc5b58zpS4JL3
	 Q74/XqwsJri+4uRc1JWmZz/b3Wpi0gmclBFvzOqxsGKNUsV/DuSZiEaUinkQu4WyVDv6g
	 8X3LBgZJd38AAJMcB6g4g30eyGwoGRN7OJTTPVGu56O0jyrSLT9Ebv02Xkf8MBpysHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=PKHLzJsX;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A1D606A31A;
	Sun, 27 Dec 2026 14:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=PKHLzJsX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798382996;
	bh=hS2bOFTmOp1QhefDt1PWTMCU89IaVVjhWhf9dC25cs8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PKHLzJsXx6iSUmzIJWvdfvy6KOCzzdItkHHYlBrpqj5K4qdH0cKdWg4CVvzxbjY3g
	 zR8y07qZkgvrSgH8OxzDtO2mQfZaT6Un9bTdTSHPhImxWD1g0pK3JY7b+im5FH0HRo
	 wnxGvoWtfNQYWZjWgqxNO6gA2M6K1MBazEP4gYdk=
Date: Sun, 27 Dec 2026 15:49:55 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] tools/nolibc: fix sscanf() when the input doesn't
 match
Message-ID: <f20a7577-f8bf-47e2-99b5-0d4d1f2eb956@message-id.t-8ch.de>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
 <20261224072826.255416-2-danishkhateeb03@gmail.com>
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
In-Reply-To: <20261224072826.255416-2-danishkhateeb03@gmail.com>

On 2026-12-24 12:58:26+0530, Danish Khateeb wrote:
> sscanf("foo", "%d", &i) returns 1 and sets i to 0, because nothing
> checks whether strtoll() found a number. It should return 0 and leave i
> alone. sscanf("foo", "bar") returns EOF instead of 0, but EOF is only
> for input that ends before the first conversion.
> 
> Stop at the first conversion that finds no number, and only return EOF
> at the end of the input.
> 
> Fixes: 22edf1f8d4dc ("tools/nolibc: add support for [v]sscanf()")
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
> 
> Notes:
>     Tested in the same way as patch 1. I also compared 32 sscanf() calls
>     with glibc, and the results are the same now.
>     
>     An LLM was used to help with this patch.
> 
>  tools/include/nolibc/stdio.h                 | 20 +++++++++++----
>  tools/testing/selftests/nolibc/nolibc-test.c | 26 ++++++++++++++++++++
>  2 files changed, 41 insertions(+), 5 deletions(-)
> 
> diff --git a/tools/include/nolibc/stdio.h b/tools/include/nolibc/stdio.h
> index 00a95a267d90..d51eab9960c9 100644
> --- a/tools/include/nolibc/stdio.h
> +++ b/tools/include/nolibc/stdio.h
> @@ -866,6 +866,9 @@ int vsscanf(const char *str, const char *format, va_list args)
>  			lpref = 0;
>  			format++;
>  
> +			while (isspace(*str))
> +				str++;

This looks like it should be in a separate commit, with a test.

> +
>  			if (*format == 'l') {
>  				/* same as in printf() */
>  				lpref = 1;
> @@ -879,12 +882,14 @@ int vsscanf(const char *str, const char *format, va_list args)
>  			if (*format == '%') {
>  				/* literal % */
>  				if ('%' != *str)
> -					goto done;
> +					break;
>  				str++;
>  				format++;
>  				continue;
>  			} else if (*format == 'd') {
>  				ival = strtoll(str, &endptr, 10);
> +				if (endptr == str)
> +					break;
>  				if (lpref == 0)
>  					*va_arg(args, int *) = ival;
>  				else if (lpref == 1)
> @@ -894,6 +899,8 @@ int vsscanf(const char *str, const char *format, va_list args)
>  			} else if (*format == 'u' || *format == 'x' || *format == 'X') {
>  				base = *format == 'u' ? 10 : 16;
>  				uval = strtoull(str, &endptr, base);
> +				if (endptr == str)
> +					break;
>  				if (lpref == 0)
>  					*va_arg(args, unsigned int *) = uval;
>  				else if (lpref == 1)
> @@ -901,7 +908,10 @@ int vsscanf(const char *str, const char *format, va_list args)
>  				else if (lpref == 2)
>  					*va_arg(args, unsigned long long *) = uval;
>  			} else if (*format == 'p') {
> -				*va_arg(args, void **) = (void *)strtoul(str, &endptr, 16);
> +				uval = strtoul(str, &endptr, 16);
> +				if (endptr == str)
> +					break;
> +				*va_arg(args, void **) = (void *)(uintptr_t)uval;

Is the cast through uintptr_t necessary? If so it should be a dedicated commit.

>  			} else {
>  				SET_ERRNO(EILSEQ);
>  				goto done;
> @@ -924,12 +934,12 @@ int vsscanf(const char *str, const char *format, va_list args)
>  			format++;
>  			str++;
>  		} else {
> -			if (!matches)
> -				matches = EOF;
> -			goto done;
> +			break;
>  		}
>  	}
>  
> +	if (!matches && !*str)
> +		matches = EOF;
>  done:
>  	return matches;
>  }

(...)
