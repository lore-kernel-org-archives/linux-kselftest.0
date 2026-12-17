Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533429;
	b=1Mpf+P9idN4wgJkL3nMUYFOSZGXPp1E/mnI4G1NXLgvhvNLkZhuqjqcfKbUFdXEnQSWZ
	 ejjaUDYZeuOul2i53ET2LQfsU1ncFwcva6aSWqSNHybbFSweDQBvAkKgafGqLjRkUbQiJ
	 XC0iGc/3OpEC5OaG3lqmwwQHpXPWpBrZaUQ0pVXIxG2qZyWGaAinrlzs1qSmhT0ZPFOMh
	 fw8iH2K8S6ZpxLHEq5a/3HzfLiFdqvHydog/Bko01Y7I4gq89GP1oKpfWwDDU9fehkNYP
	 knehCiy/rY2kkA7OK0PLXRx/3nRuyANgkr5aLiV8+ZiozfRvuQKjlzm4S+aeVYLaNEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zmSYOYYoWzOH7auSDB/u/83NYB2GQM9ODnJ8NGaaD3k=;
	b=KvZwCS9e00GDoqB3O2DYDoOQtT4zVhE2mrR3hxNfySC3PF4qHawkyAVpaU7ChxgEGZP5
	 Fgh43Z8HBQrcQw6lANjeJWA3YGQnWjqO0tsxMHaqo26u2haHmjwGrk1KlMXxoAAbdzb0D
	 CWHPGLmVCx5S5MHgkgdDMYyIcaAzLkKRNlHGW1iO9SVONjuiJaUPLGm6le6taCPNr76Ae
	 sub1/F4mmbupuR9f3I7gQ642p41O3ATUVPpSiGZliab6inE4JOI+2aKNzvGqKXNV/3/oW
	 l7uaEdnzF/XoiaSdvTDSWy8U3QSQoVD36PoHhGXjepDn8Oc6sYvYjogSutywh9zIhOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIXZapDX;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9DD606C994
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9DD606C994
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIXZapDX
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1241691c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533428; x=1798138228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmSYOYYoWzOH7auSDB/u/83NYB2GQM9ODnJ8NGaaD3k=;
        b=YIXZapDXJkWsxOkwlB/jLkIXOYqihYNU43VKbS3nDT2nv1R3Im6zkrIbcGBB9mXCGf
         n+WCWU/anMbRZNmLpXCtxtq2vmX67kB/ToYXxNOv9bApCNwyKUoqI6DhPoDaWV+pDLW+
         2rz3vd7l7V592OhihBtfKmFvJLEjOVYUqZDajtQbUfAX/aZrbMBKaOmV5IRLCjmsZxyh
         OiPFdL6q84Hmx/M/649dF2ZQOwA1sgOSDfh91pbIsRFLCXjFECb7SE4gS3OU539jXkbQ
         Fc3MhgwBAL/RbZTQfnvKQW2zsX9ebL3nbyZwy87fUprMmhUUsi6VVq/dkpXHdMXFTi3r
         WE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533428; x=1798138228;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmSYOYYoWzOH7auSDB/u/83NYB2GQM9ODnJ8NGaaD3k=;
        b=ltjJ7dK8HRTDED+fY3okbGQ7V0L4ukGODQTjrAifijpbaBYl0KZPFuIzuPIMVPF6U9
         xT0tWJclnjdDxu8+7yDzuJ4w34Fjbm7b83RVDqn1Iao1v2MZV0WeuxQgBM/dUuKOpn1X
         HErm2MN75qc5vv0uNHRowjkOOxGfKBxp4a3UD8ltchgDc0uuYM6gGGuKuRNWoi+Lj157
         mlgNmV7XP8CquaE/ESPEJZLSGFsLFbGVWQl5VcBnHCzU9TAdRRAfYSHc+XQK0cJXHSFk
         SEkqYImvSEhPSfCLZGyOJ1cDL8fcnp03tSo0Kof734IbwaXugRxShke5XBpfH/ivimZ3
         +0hg==
X-Forwarded-Encrypted: i=1; AL+hErFYjmuLSHvGEohKNyHkC99K4oU3Du4p0fvPPH21ORYWBZ8tnocYIDgs2GOD9fAym3yrqwAYPsO1j2LLBiqPxrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uExCj2vY/NsnzfSDkwT6SnocAbS2Oh7i8xHMspMAcl54H+x6Gmp
	fKA0Me2zDjMBHoSXXKhiEhXA+bmPX4uvSoO0PuR6yZ9uAtzXK2ZxOomA
X-Gm-Gg: AZFdTZc2DvYGSdgTsKDhfKq758ppzofZimy4cKg5uco3er494jD0XPObuUAyKAQCf5M
	jP8Q3LW/D7Z7oIYHLrphs0wz3dXRvxWht2Ss/uPxI1H2fdsIqMieGJUiGvyUQdb26r9hPqEN3+R
	Aa8A+F2UgG1/ux0xCZBWQ25uz0ZB8LqTtuyQOgZbP5BIShlEZgvsSefEyCohPC9WHZRi4PoJCQH
	JVtoSAznU9A+CTJ8f+EVQdZe36XliI8tx/N3/5QAle7GiwhcZathWrOef1szm0V1XRPiZUpEAsZ
	907he681DEdJwdJpm6AiGA2Jct94R5cs+nmJVnrQSoEKkRkSjqM6InbuiZkJx9P16S5ND1gCvDY
	07IyU9+S2UYHYiXzCS9nJBifhqzGaIALFQm9L/rCIK1K3KbVrlwjpdEP3J55eZpMEZGIbJDRWuo
	WbPjcTf4B65Mz71ag5jIjtGL4kLvZEamFqAOwC9Z99x+904oFud4+6SnUF2ZnvOBQEdjFaca/If
	CQHvAdGENLmTvn2i9etAR2wlBQmCxGR9lHNOgkKWwDlGrhA/aWd8zNIDFpYjMA2/EbgCqbG1Fab
	8RxWzFlIDGF7qVvRNpFQ744OHo5zp8lKdd19jNBo5kT9GwdfBJO0kksgXDnkcdjeO3T5yDQPNbO
	fcGdDMBmx38s1fJcluQxnYkmDBKl8sq2dmxq49Av07OI=
X-Received: by 2002:a05:7023:d209:10b0:1b7:7e58:263f with SMTP id a92af1059eb24-1bc0c20428amr2348852c88.31.1797533427682;
        Thu, 17 Dec 2026 10:50:27 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm19310635c88.5.2026.12.17.10.50.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:50:27 -0800 (PST)
Message-ID: <105cd079-efe2-4a60-ac67-12296245c27c@gmail.com>
Date: Thu, 17 Dec 2026 10:50:26 -0800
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
Subject: Re: [PATCH net-next v3 03/11] selftests: drv-net: tc_flower_police:
 Test that rules do not leak
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-4-mohsin.bashr@gmail.com>
 <179751860732.3147.3052125380687529423@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860732.3147.3052125380687529423@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 6:43 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] police_no_leak() sends bulk hardware-offload work through the
>    shared cmd()/tc() helpers and never raises their fixed 20 s timeout.
> 
> --
> 

As responded on v1, any value we select would be arbitrary and hard to 
justify across the variety of devices. IMHO we should use the default 
and circle back if a device needs more. So far I have tested the series 
on two different devices, and both finish well within the 20 s limit.
