Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202703;
	b=ScqenkySAx6OEYDdH6CmfrBfb1p0s+I4oB4Yy+qCBklbrnAL0t39VaX9+rYxznJxOd8f
	 PIqlalBQ8ecPbe1G1IZqmcAh9Vt49k3PUb2RYtOhOaWmh5Ac1rFDNDA2zNVoAU9z4JeQW
	 OqD3KTFEyp/JHGDxUIDMD1gZyLUa8sKpH6O7am1RSq2RwFBDNalA3vrVuRJaBk8XUwnfj
	 iynQSNYNwWXBzifZmr/J/Wr5UXLZ99NDZi4ZcgdGqzOrMBLP3y+Cs3bCggFlTBIArXP+z
	 +tjX1jaY4atPsoJtwdiLZ+HR/ErzvPNYOpk0QKFV/QhpAlr/A4MdIWSU3Dgy/f5llBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202703;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tweWR2jU82KSiWw8aGXWo+wu6d6S53j7gVQLsy5NVSo=;
	b=QgaqkIdkNXFvrtg9JhHAqdy5XsFpd80wPo15A4OTLVhzg0c8ZC+lBjF3+9m+5YvJZxWb
	 e2sIkE6xpF6fF3t885Q81wk5zYKIn2MlTN/6eYh5W6NQBk95fBqOnbF4YCrFmOZTl7X1r
	 WbDQA10xxa2VQ6sMQ+nkjZquLYaQeuCX3xpEFsvDY9awjrLiG9A5t8z88zOJ2ktsA9p3p
	 dxtJtNcvHmzdcunHrWLOzo12w09TgMsCyfIO4IopfCho+D2nCZNfBHCKGWVUdCcvsWna2
	 vCrRMuwFz59U5bVyrWseqsJMHusIYFqywTLeE+XhD6QQX1i+yirmUMRyZcNCF+nAsxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VkkgiopX;
	arc=none smtp.remote-ip=95.215.58.220
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9FD606A327
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 09:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9FD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VkkgiopX
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hQYb7Are9MpOPtwKaLHqll33YwlX6qME/8c++vE1LaI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796202699; v=1; x=1796807499;
 b=VkkgiopXHGwR3rgjiRNDT7aB5uQqVwahObanr9VUK4hqCAfgSQAh1JTVGAAFFb3TIb3drQDz
 OvnbygOx3OSaON5ZUry2BOlhFsnc/RzfNK2ShngG/h9vY/fqbUWUxthZN392DUEXl3Y8cf3IIDN
 nOffwknOdgbV6HuhMCVGh9cY=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 79d3e35ac2c642b0;
	Wed, 02 Dec 2026 09:11:39 +0000
X-Mizu-Trace-ID: 79d3e35ac2c642b0
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:11:24 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Minghui Zhang <zhangminghui01@kylinos.cn>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org, Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>
Subject: Re: [PATCH net v2] selftests: nettest: reject negative and
 out-of-range values
Message-ID: <aw_gvBjp0d_4zErt@fedora>
References: <20261201133729.21727-1-zhangminghui01@kylinos.cn>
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
In-Reply-To: <20261201133729.21727-1-zhangminghui01@kylinos.cn>

On Tue, Dec 01, 2026 at 09:37:29PM +0800, Minghui Zhang wrote:
> str_to_uint() narrows the unsigned long returned by strtoul() to int
> before checking the requested range. That conversion is
> implementation-defined for out-of-range values; on 64-bit systems, for
> example, 4294967296 wraps to 0. A malformed or incorrectly generated
> numeric argument can therefore make nettest run with a different DSCP
> field, protocol, port, or timeout instead of failing, potentially
> invalidating a test while it appears successful.
> 
> Keep the conversion result in unsigned long and perform error and range
> checks before narrowing to unsigned int. Reject a leading '-', including
> after leading whitespace, because strtoul() otherwise negates the parsed
> magnitude in unsigned arithmetic. This prevents negative magnitudes from
> wrapping into the accepted range. Also require a trailing newline, if
> present, to be the final character so the entire argument is consumed as
> intended.
> 
> Found while building and auditing the network selftests. On x86_64,
> without the fix, -Q 4294967296 and -Q -18446744073709551361 proceed to
> the missing remote address check. On i386, -Q -4294967295 wraps to 1 and
> does the same. With the fix these inputs report "Invalid DS Field". Valid
> values such as 0, 255, 0xff, and a newline-terminated value still proceed
> to the following validation.
> 
> Testing:
> - Built nettest with USERCFLAGS="-Wextra -Werror" and with Clang.
> - Checked decimal, hexadecimal, negative, whitespace-prefixed, overflow,
>   empty, trailing-data, and newline-terminated inputs.
> - Exercised the rewritten parser through -Q, -p, -P, -t, and MD5 prefix
>   parsing.
> - Runtime-tested the parser and loopback transfers with both x86_64 and
>   ELF32 i386 userspace binaries.
> - Negative and wrapped inputs also passed under ASan and UBSan on both
>   word sizes.
> 
> Reported-by: Sashiko AI review <netdev-bot+sashiko@kernel.org>
> Closes: https://lore.kernel.org/netdev/179612783154.3146.2116613211232217894@kernel.org/
> Fixes: acda655fefae ("selftests: Add nettest")
> Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
> ---
> v1: https://lore.kernel.org/netdev/20261130115512.57185-1-zhangminghui01@kylinos.cn/
> 
> Changes in v2:
> - Reject negative inputs after optional leading whitespace before the
>   strtoul() conversion.
> - Test negative values, whitespace-prefixed values, and wrapped
>   magnitudes that could otherwise map into the requested range.
> ---
>  tools/testing/selftests/net/nettest.c | 28 ++++++++++++++++++---------
>  1 file changed, 19 insertions(+), 9 deletions(-)
> 
> diff --git a/tools/testing/selftests/net/nettest.c b/tools/testing/selftests/net/nettest.c
> index 1f5227f3d64d..238e52ac32b9 100644
> --- a/tools/testing/selftests/net/nettest.c
> +++ b/tools/testing/selftests/net/nettest.c
> @@ -17,6 +17,7 @@
>  #include <netinet/in.h>
>  #include <netinet/ip.h>
>  #include <netdb.h>
> +#include <ctype.h>
>  #include <fcntl.h>
>  #include <libgen.h>
>  #include <limits.h>
> @@ -625,24 +626,33 @@ static int set_dontroute(int sd)
>  	return 0;
>  }
>  
> -static int str_to_uint(const char *str, int min, int max, unsigned int *value)
> +static int str_to_uint(const char *str, unsigned int min, unsigned int max,
> +		       unsigned int *value)
>  {
> -	int number;
> +	const char *p = str;
> +	unsigned long number;
>  	char *end;
>  
> +	while (isspace((unsigned char)*p))
> +		p++;
> +	if (*p == '-')
> +		return -1;
> +
>  	errno = 0;
> -	number = (unsigned int) strtoul(str, &end, 0);
> +	number = strtoul(str, &end, 0);
>  
>  	/* entire string should be consumed by conversion
>  	 * and value should be between min and max
>  	 */
> -	if (((*end == '\0') || (*end == '\n')) && (end != str) &&
> -	    (errno != ERANGE) && (min <= number) && (number <= max)) {
> -		*value = number;
> -		return 0;
> -	}
> +	if (end == str || errno)
> +		return -1;
> +	if (*end != '\0' && (*end != '\n' || end[1]))
> +		return -1;
> +	if (number < min || number > max)
> +		return -1;
>  
> -	return -1;
> +	*value = (unsigned int)number;
> +	return 0;
>  }
>  
>  static int resolve_devices(struct sock_args *args)
> -- 
> 2.53.0
> 

FYI, If the issue does not affect the currently running tests, you can target
it to net-next.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
