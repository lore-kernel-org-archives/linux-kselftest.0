Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290817;
	b=ODj8ApHzajV+nbJ85X2ELrCbEAakYilZ9l6HvtBnQ8daFnEFlv/m5aCAUPIJ2WJoCcEa
	 jb+zZjjgALIRCmjTGN+nx3rGnOWmbhCtoFKakaei8Ei438mjIkf5mWlW1CdH7mbR1w73L
	 cPHSVsOuNXK4KrIvQISpFjB/nF8K78lpV7VZNbWOYPlX09qJ24ITnvsfJXfRkK0h6s9lQ
	 g9KuhdXz8URpvGIHk3oaP/g8pr0HtSmwTBJr2S2fSVo7n/e+NpYOipoNvpI4URbt/xnEr
	 eY3n5wwE/VDZCUnbbGDtbbW+47yqoU3hoiOTRBiBWAFWHxnkCdKEa6PFLdqx46goV9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
	b=v2jvsBZ52UhDEBxGzUGXqsmFuP81YitbS7j3gT5ArGCMwBO9icqtAQDoosgVr7lDHh1o
	 kZh75WsQ86SSffLZEhXjEtVPsG+GruqSaiEMnJyTXQ3X5YfkB2WAi9WMAeKyzZ1DzIsdx
	 2fAPk0fdtuCO0SAoRyEv2rhakGrSt896rhi79HTUZ8vF0mRYRXFUSj32nShtQ0audfWBF
	 GEQLhOtD71FdMnkRm59wDsI4tRL2BXDK1EDdrx4SwvmMX9JCYWkTHaxdaZd5ihDEm4R4D
	 oU2LoMF56ac++xh4+dzCENC6e9nkUPQJKQj6FFazoLamh3/5NlxBSsHwVBNf38OmmGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hdZt2KFy;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCD3606A322
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 09:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hdZt2KFy
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so13393355e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 01:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796290816; x=1796895616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
        b=hdZt2KFyY13IkVtbOLXkEb7PlODGNL/UiV6lqj+xibC2Flz5E/R6xr2nOyDkktjIEH
         FQkfR+9BIDw3hEwBk7ADVCeDCwLOJ/X9C178n1NAf6BH2fmd27msDWkXLA7kR0aPsk67
         iLODyJX9ChE0EdPxBG2XpiN+Qe1ME2mWGH4/wbBHczOf+7B3G9267vhHG2q/zW/mhUEb
         mc6cQHXh+WARcv1B0fRA4v8wdYfTVX1lcahafgEbGE5UDhRUwRuzF5QthyhslM6sP/+M
         Gkvct9WhHLGtBYSfmJ9rKRzdUWmgGdlVxJz7PNg2lxp2PP8FErf0yKeHk4RjCQLjYRiG
         Co2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290816; x=1796895616;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
        b=jPcnpe5yLARzHqax9OvTmsuCZURSGRvmNepvK4vYA8dJdzeJub/22Uy+FrVXv7JKpJ
         DeBw3myZ4hr0Bd97W36VZudox2JwMmHsuJOc3v5Nph20xmXepEMg9pxEoZgdPOEMIRCN
         bjJlad4+RiTF8t2GF5Vtr2t48sGl5Cj/Nqn2QcWWATgCwTqkcTXRRgcGbPztMXBgZTOt
         /1Kgk5cFsOo3T6TV708dZ59ncW32UB4SvYJHdTn6oe/C30Qm0OhlCz1s131ExxW5sz0Z
         XaqCnjoPkMozyx9b4Wo12uEGuxiA6+9kT/TQmIG1N4nAcaqQ7v8K0HkleJOI1zYGgJgk
         SohQ==
X-Forwarded-Encrypted: i=1; AL+hErFT1UPiLw6JG6UxA5Z5QVxAKX19VlEx/pcMWgvXe8unw7qUTHRovoeK+dP7pmG19R4NgOCu6DdPMu1S/77MSrU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eV4YWiQBu8dYXFrlg6oCeXjw2MtReJmGlZEMJS9UDRRPPzWv1
	xlK4lEr0rgWgvfQWs+uL5+m+cuVHeUfgtT2MJDHN3IM0g53H+M1eMuEFarRfL3PsrDY=
X-Gm-Gg: AZFdTZed7d7IuicN1AeH4fDkRdp4A5ZcP2/YDR2EcixcrB+d+/HxbR8DrkWj5v//Ugy
	tw3nWDmyFnK+i54fdlcYSQsR4o2Yu5Yz40sTVMfa5pf/IinQ1s7XDb7HtUEWobmyVQhwoyLSU5L
	hVvpyWdyLbzkuF8IZnMwcU1yXjlRQYmM7hp9zLu0sHluH8y4sfXUtTuqVZAWh+DMqGUqEKlHNHM
	gVtyeYp6b1gS8r0zKJc1FqJacJhMD4NKzQfv3QbaHN294SWgJc6GBf/TpFbYHO59J5ndVIS1OS1
	uYmNn0LsmCfvCX0Si8EJ8JdJ2xMkruOXV1z3GCZCbD1MaJfilWYEiZEAn4DwznEgca+bo7YJTGI
	HYxnTS9GvN+3qSup28iQr60sVX1HAzMnT09t+yheTU8Oeof98us033u8B3apEEHqcte2Rmbpr8j
	4qqYfWEuRkwXyOUIfmPUL9cilTFXAw/xeKKWzDCjJt2ZW9Tp3IGkGTIitoHDO+pOqV6V+L0Mnn0
	9EWyNCex0us5zBRqiwT4I9p2fqP41kYn4g7oey0YhLPtYauQk7htqW89ErSRaOUP/6GBMIfx3pt
	HrO/7XA7Ne9LDFF9nK8E+/nZFz5KNZmRaOvtQTtYmdVFQvzP3+Kx6ZPsFput+PNhSG93BKwdHRs
	SzFm1
X-Received: by 2002:a7b:cb42:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbe2ec4eddmr11993775e9.2.1796290815881;
        Thu, 03 Dec 2026 01:40:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm66182145e9.5.2026.12.03.01.40.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:40:15 -0800 (PST)
Message-ID: <46e0e7bc-a521-464c-83ed-5e119696064f@6wind.com>
Date: Thu, 3 Dec 2026 10:40:14 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v3 2/2] selftests: net: add a test for xfrm policy
 removal
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1796200887.git.ralf@mandelbit.com>
 <1894c17e6f839d233000b58186131d442d3e9672.1796200887.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <1894c17e6f839d233000b58186131d442d3e9672.1796200887.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 02/12/2026 à 09:52, Ralf Lici a écrit :> Check that a connected UDP socket
that cached its route through an allow
> policy stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
