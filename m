Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943688;
	b=x10qsDlu5Ec+Mhwk83W+VzGYYMapUwW9djV3pm12cnmAj7I0lFLmKladgVuauDDDSxeK
	 AKX3AGXmu8sLzHmne9loecGnAlpCKIKEpQsK77FLsZyOdiKDRks1CeuM6Mr12uez5F6e7
	 XfZqbCNVIbyCJPVfn3vQ8pC4E7d3xugf8saA1CvssKlnGTbdcCGbSjaZ0H6XByXJe9RWx
	 bqHoe7h4oVMKOby9/9kKpGJN/Nw8iVRNCuSsb5n6/vZa8BljMLR5T0KuyXVKzbHTm8JGI
	 ytOK2dmeYnt5GEIRKSvi22HVYn8aM1M0ODCYzjiumTov6SosQUHoUeZBsL0aCo5l+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:X-Clacks-Overhead:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=It8B+x80W/Q4h45QFehD6P0NALbSAyr5/GjV43PIxGs=;
	b=ksVNNUdMg58TRpEJFSNV67u+Pl+2JmSuI8zkn9VJyK4H1smeB5Ks786p/lwmkWIVbN0a
	 jRWO5v34O6STDnIJaGp/xdhF8LsE1U2ntyF2A3p+Ib2gTWpsY6gHFJhOrsSlnOOQeWYbj
	 ghkXmkuSHoLAaLEZJ0qsBDaTA61QK7+nrGlQALPbJt2B+IYfwqIwufteu4tBt5RkAOY8t
	 sj7AH/PDpbLjpRgRac6Qd8egV9qzepyDSpJCaITUTtnvgDTIH2Z5ZVt51u+L86W4euaU4
	 hxhtmEyhzEBdzrBwLU2+MpuqA9ASe8Tsj828FxKL6KRwT4eqX7AdaIC6DaKsDQ/waaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ingeniumdigital.com;
	spf=pass smtp.mailfrom=ingeniumdigital.com;
	dkim=pass header.d=ingeniumdigital.com header.i=@ingeniumdigital.com header.a=rsa-sha256 header.s=google header.b=Dd+QylJy;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A178D606A338
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 09:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A178D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ingeniumdigital.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ingeniumdigital.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ingeniumdigital.com header.i=@ingeniumdigital.com header.a=rsa-sha256 header.s=google header.b=Dd+QylJy
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so6051030b3a.3
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 01:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ingeniumdigital.com; s=google; t=1795943687; x=1796548487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=It8B+x80W/Q4h45QFehD6P0NALbSAyr5/GjV43PIxGs=;
        b=Dd+QylJy5AXByxJKdAubJ2Fvc0Co0LJVr59WJ4+dOQH/KEodEN3Vubi+TJhgNnoUs0
         3FPz5mf0JctcnnMRdFsrTzQTurNjVFy5/hg4DTbYOg3VfeQthMFUOghaZUU0W9Lv6YtA
         Qj5umlCIelp0PPg9KuxgALp+aK7fYg+FFAFSSq0vdaFFhzZsPbq5DBru+RSvJPoZObR7
         uTH13LqZ211t6e+BvRurssGRFsuNp5ap6E6O9l7D9SvnM/2rD6zVnfKiLHcvY0Ch4Xpm
         5/YYWvIfglgi4H/962tXln9+T4N/vdIXBajbZoJrlNQYrGqJMFzwlYGIGv05WqziIdAv
         6z3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943687; x=1796548487;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=It8B+x80W/Q4h45QFehD6P0NALbSAyr5/GjV43PIxGs=;
        b=hdwe1u0E2V1zP/1hOqA16XYhQyqAs1PuMs1Vi7qJ2qRletODWYPQher7hLI/eccWNp
         0G8iGIEfp95opF+Jk68TIzwyr+ZC8267jd6Zc+0RmTE/ILVMWi/nnwt0CBCv6+Pd9a6A
         nf5n3Sy7Mp8tz1YvGSheyFc0/4MoU+34M5glN/k2elSnfPEU0oHuKJK3AVu3+vRk8LMK
         2FY5J5hXiEPq39wrG/eKPkrGyqcUKJojIMvIjQ2oIEdxNJUQ7KQqnRQGZSJfic1Z3mGF
         FDm8W1NNf+AqS9Iuht3/uMwDWgTI7vVwUE610MhKf2sx6B9yJfuLI462tdZcUPZeSup2
         rrIw==
X-Forwarded-Encrypted: i=1; AL+hErGVV+/FydWcL5ARFbVoEMI9ygs/KO+eaEW7Glrh6VzXxkI9KomCoD4gY1pAQc++a05eS3ZbHEexgsJ3rbxvhg8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b81XuxzI1A88aCJwcFO3P0nTIlYoas4efUS2PIjxomhuPYg9e
	Z3JSH0Nb2P5INBPW5s8vI0F7TxBmw22eDsA+aa//yBKFmq26s/nACpMqxTeNXUdrIQ==
X-Gm-Gg: AZFdTZdQirKh9DLn2GP6asgHzTwWRpX3whUQ04S91pUrPh5QWk5cGVVxWIdDkO1AvL/
	5pT5L7XGMBbJLiBJdugmYe6TCJoPlB+a08SL+ucp/ux8kocr7DQ68Kl4ewcIxZhw2YH7mhW4tAf
	kmzqzO+JiHeruA2ycF3xtKyeTSxhZHuQ2pxDIrRcVRMk+OaF9inpxVtEvz3jTtn/HaRN2/qK2Jy
	meGvGluBxhAtsRaJ7F+QML7rHTvg2cdLz7hZgy6LHZ4MbwR/F/ts66dApyyjDgpmM5TgDzLi4lR
	NcmzhVxXYj2hpsG90c/dwKRmQXGgOUtnRmhUGYmnfrHkneRTZfaJyP5Y3lifDYtHUWkScmKyYCh
	nysfWpWFPOFNyedAWd3BXyicGjzraXYfzK9FCbs5ysec3f/dHEvD+AdKoYmXMqKEZuqH+tG3tFb
	azwNYOot5G5vx/+4aSv9/FEefGgqz2gFlUGlnRQDqQwIsSvAsqksZ4ukpPRLvodBuwLhPCy847s
	hbgrG00ixdDGdoZnMv8g2CkHeULkd6I3+i0tVQAx93V3gUCx741iYCWB+lpZm+s1QVpzHQVt0HP
	tNw2IcMrcQrf9iHNGTRO7uEOVG5iyzWVoEcTdAMePC0NnE/2
X-Received: by 2002:a05:6a00:2e11:b0:892:e080:4edb with SMTP id d2e1a72fcca58-8c87d51d38amr30257363b3a.60.1795943686573;
        Sun, 29 Nov 2026 01:14:46 -0800 (PST)
Received: from ?IPV6:2001:8003:8802:7000::9c4? ([2001:8003:8802:7000::9c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f11da2sm15054348b3a.55.2026.11.29.01.14.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:14:46 -0800 (PST)
Message-ID: <ea921655-5095-4be3-a734-5e18fb085466@ingeniumdigital.com>
Date: Sun, 29 Nov 2026 17:14:40 +0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit
 configs
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Brendan Higgins <brendan.higgins@linux.dev>,
 David Gow <davidgow@davidgow.net>, damon@lists.linux.dev,
 kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org
References: <20261128230153.590355-1-sj@kernel.org>
 <20261128230153.590355-3-sj@kernel.org>
From: David Gow <david@ingeniumdigital.com>
Content-Language: fr
X-Clacks-Overhead: GNU Terry Pratchett
In-Reply-To: <20261128230153.590355-3-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 29/11/2026 à 7:01 AM, 'SJ Park' via KUnit Development a écrit :
> The prompts for DAMON kunit configs are not clearly saying it is for
> kunit tests.  DAMON_KUNIT_TEST is only for the core layer, but the help
> message is not clarifying that.  Clarify those.
> 
> Signed-off-by: SJ Park <sj@kernel.org>
> ---

Acked-by: David Gow <david@davidgow.net>

Cheers,
-- David

>  mm/damon/Kconfig | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
> index 651b4fd1a844..7054fc8f3196 100644
> --- a/mm/damon/Kconfig
> +++ b/mm/damon/Kconfig
> @@ -23,11 +23,11 @@ config DAMON_DEBUG_SANITY
>  	  If unsure, say N.
>  
>  config DAMON_KUNIT_TEST
> -	bool "Test for damon" if !KUNIT_ALL_TESTS
> +	bool "Kunit tests for DAMON core" if !KUNIT_ALL_TESTS
>  	depends on DAMON && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help
> -	  This builds the DAMON Kunit test suite.
> +	  This builds the DAMON Kunit test suite for DAMON core.
>  
>  	  For more information on KUnit and unit tests in general, please refer
>  	  to the KUnit documentation.
> @@ -53,7 +53,7 @@ config DAMON_PADDR
>  	  physical address space.
>  
>  config DAMON_VADDR_KUNIT_TEST
> -	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
> +	bool "KUnit tests for DAMON virtual address operations" if !KUNIT_ALL_TESTS
>  	depends on DAMON_VADDR && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help
> @@ -65,7 +65,7 @@ config DAMON_VADDR_KUNIT_TEST
>  	  If unsure, say N.
>  
>  config DAMON_PADDR_KUNIT_TEST
> -	bool "Tets for DAMON physical address operations" if !KUNIT_ALL_TESTS
> +	bool "KUnit tests for DAMON physical address operations" if !KUNIT_ALL_TESTS
>  	depends on DAMON_PADDR && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help
> @@ -85,7 +85,7 @@ config DAMON_SYSFS
>  	  the interface for data access/attribute monitoring and operations.
>  
>  config DAMON_SYSFS_KUNIT_TEST
> -	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
> +	bool "KUnit tests for DAMON sysfs interface" if !KUNIT_ALL_TESTS
>  	depends on DAMON_SYSFS && KUNIT=y
>  	default KUNIT_ALL_TESTS
>  	help

