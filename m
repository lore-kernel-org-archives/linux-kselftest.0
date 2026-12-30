Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646210;
	b=mb9A5KA6Uyt8s7RSz1wQB/JOWb1wQdMGpNAa9uUopBQju9CjnK9oMluqhwk6R0yi2XQu
	 zQQJXDIlklNtU8v9xQZzBZgcesoZlwVB8UROeoJ+We002+ZWIA3nfg+vgKnNZovAlNbnD
	 smkR1akTOTpBbJwTOZrip522WE/olG3nOwwSQQEixRCyM5bBla62UWcoRPRW75JsGySfD
	 /oEn3vEvoRkMRyd3We2S9mwaLrruEKZBPzyhEF/eD8eiq7N99ChhGAJjgVwHP1pooPTsl
	 /RqMvKviNJShVDoHDLD3Qo2hSuj3R2ks9fDceiL/WoL8Ogi0sX7WiAKcQAhvlj2bHOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646210;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=G6KEr9CfV/4/2Ac4dpYurvQvre3L+TtUeuoqLayKg7k=;
	b=QM2oDiKaDeTWCvowhoabw1WLkRUNd+GkvKUp9FkeSZEeTDlQWRF2JEKPZg/WGz3SGJUu
	 DeBnHe7DOc35m5XnzqnzEtlbi5YmSlV1lLwW1j1hoI66HhcsM8144FiLOKzOqUjB/DysM
	 E1/0dRP2W0Coxu+AtHt5z+nR77Bla3BzqhSa7lOCDusFjmn+SPf9rz/Trs4RkHC6kmC4j
	 Srlb67d6r+5PSbsVUIq3FKf49T0I3C2BjmW6Q1nsPUYpHwIiMwZ+jyal5QDwJwjv3UIM1
	 /3VkJG846CWLWPKzTdQCPGr+p4audtmK4M8IxQL3r+MgTcsIU5Ap+Rmul0RjhjeX+Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=J7hQPGuC;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE0D606A31F;
	Wed, 30 Dec 2026 15:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=J7hQPGuC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798646208;
	bh=+CkQB6atgqcUN4omEDA8JRuQoCL9gHgUjA0GhiFZ2DE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=J7hQPGuCk7wQbIhfWwatIgxTUBnpmnMF/PV6ssSiMeCn7Rp2mFk/CqKrSE/f2eTLU
	 wHdwhWnTgxiQDP6Fn+hRTnibotmZQXMsWRL6ETSRQv+M6Tub3gpR5Y5l/izBkGywFP
	 aCoSX6O6x2SR5wfElaV4JNRyETv9mM77Tt+Pb2uU=
Date: Wed, 30 Dec 2026 16:56:47 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, Shuah Khan <shuah@kernel.org>, 
	David Laight <david.laight.linux@gmail.com>, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] tools/nolibc: reject base 1 in strtol()
Message-ID: <01c6f84d-4b3c-4822-ba27-86cabddf5482@message-id.t-8ch.de>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
 <20261230135747.406694-3-danishkhateeb03@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261230135747.406694-3-danishkhateeb03@gmail.com>

On 2026-12-30 07:57:44-0600, Danish Khateeb wrote:
> Base 1 is invalid, but strtol() accepts it.
> 
> Also return directly if the base is invalid. endptr is then no longer
> set, which matches glibc and makes the next fix simpler.
> 
> Suggested-by: Thomas Weißschuh <linux@weissschuh.net>
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
> 
> Notes:
>     An LLM was used to help with this patch.
> 
>  tools/include/nolibc/stdlib.h                | 4 ++--
>  tools/testing/selftests/nolibc/nolibc-test.c | 3 ++-
>  2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
> index cccb8922bde7..1d5f2b000266 100644
> --- a/tools/include/nolibc/stdlib.h
> +++ b/tools/include/nolibc/stdlib.h
> @@ -446,9 +446,9 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
>  	uintmax_t val = 0, limit, old_val;
>  	char c;
>  
> -	if (base < 0 || base > 36) {
> +	if (base < 0 || base == 1 || base > 36) {
>  		SET_ERRNO(EINVAL);
> -		goto out;
> +		return 0;
>  	}
>  
>  	while (isspace(*nptr))
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index f8f1c30bf5ff..fa605a84737c 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -658,7 +658,7 @@ enum strtox_func {
>  static __attribute__((unused))
>  int expect_strtox(int llen, enum strtox_func func, const char *input, int base, intmax_t expected, int expected_chars, int expected_errno)
>  {
> -	char *endptr;
> +	char *endptr = (char *)input;

This is not explained. I am also not a fan of setting this
unconditionally for all tests. It is only necessary when the base is
invalid.

What about the following? In its own commit.

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index 1ddbe1dd0619..c5819107a055 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -673,7 +673,13 @@ int expect_strtox(int llen, enum strtox_func func, const char *input, int base,
                return 1;
        }
        actual_errno = errno;
-       actual_chars = endptr - input;
+
+       if (actual_errno == EINVAL) {
+               /* Unsupported base, endptr is not set. */
+               actual_chars = expected_chars;
+       } else {
+               actual_chars = endptr - input;
+       }


>  	int actual_errno, actual_chars;
>  	intmax_t r;

(...)
