Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325930;
	b=djus4VLfWS0lneSoMzWPCeF7aMrS8amULnjyUTM1GZ2K9jdW9R+pSjD7pfc1OkDjJrRB
	 +IssbHELzpBkvtOjDIyeRrmyb4o8g6E5V/ZSK3kwKfSzVwLD5TkLeAagOqU0vt/mZcyzR
	 dZjxzw+ZzknvpgKRtQzy2tfjWSVLb45tl4TV8SHqmjFdd0SkHApBaI8BeXQVE6QyAH2CQ
	 j47J3vJBMg8NcIel9wUb6zGB9e7ajK9k8kRK9XKiEBKr7AgDRQiifZWMIgHvc3bW4PT3k
	 zcxpoynu36hiS44W05lLCxMNRAGYmQ0zva+wa4RPtedXS6XzYj0NwaPsIXwWfhHOGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=I7WfmzraK5GF6KRQx6UEPFtQZbSZ7fH4KdIKRCgMTIA=;
	b=MU5yoOesmC8438S+XRo8OmqxgN1Yrn4f5asfwtBI6t9r/6vlITRSzNfBzvupUvT+nJhj
	 nrMS55Q5FtKHifnWkP/dKtaJgpkcuDBoxVYeqacgJTA+fa7yYcmt/dVGiBOkRUC7Zoz9r
	 krGLzXNo6nhZpWh/DuHCr7e9JUxNQUjcvE8tFjJ49qfjiYp5Imufl0JzqUcRIpoRCzNp6
	 AUdJtQpCGFJH9OMbkSCy+WnuiSGWD/E9r3sNznJaNMPuMv6glwYwElOsJFHwdxiX6bxcK
	 7IfWfHQorGpX0pgH0lpkdmc40+oJJorr2JyWNRbsT8Ej9QqMskn33xy2eKZ+8ew7Evg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Up8M6oWJ;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3CD606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 09:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3CD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Up8M6oWJ
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b8b7405d17so152287a91.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 01:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325928; x=1797930728; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I7WfmzraK5GF6KRQx6UEPFtQZbSZ7fH4KdIKRCgMTIA=;
        b=Up8M6oWJPycevdJLfqJeKyBN7bgUo5n2rN6WSAqhknKnOGbkiBvk1Ir15P7BmNBZPp
         PHoPo5tCvOoYxDmpT8zS1gRv2ijtVMoBAIqu6uRlIEAI7TsJmGNp29KQT3/ULPxaXFBm
         DjhT5xCiET1eEe6AQLos9UR6c5tbKNBIPoWQQlDwlt1QPSXBpRueopScDNQsTFAl5yna
         CF/i4gKUK/GWQuICr73h6MNJMMuKo7WVWSx6cGltCaesWSiu+fasRgD9l04HvetfOH3v
         gLEuxrQOOi/i3sVhYUkw587KkBdnUp/rzEq99tVlkXDm7sS85xsHZD/h2rCsGpQwOlvI
         PcoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325928; x=1797930728;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7WfmzraK5GF6KRQx6UEPFtQZbSZ7fH4KdIKRCgMTIA=;
        b=NjHFMrel90d4NJH28oWa9bCUwnNbM/SXoQ7bVhNXvtG2s6pD6DHVd5+sViMaxgpXAp
         ZFkKxVeEtzFjv7g+m2HyaJRkrBXvtQD3FwaMJBAh3ieTvuqap+aWRCe6UZz2PD0SaJqO
         5/C/qQcUer2Umt8v0huVLYHIk97QlRGVZNpLzAsbyir2B7IcbkcNWP40ai4nflLo6/lz
         fko86EZO0d+iglLQAExCfepfm21ptXY2idpMLz55ilo2uCK6IPkLpAsr7ADIIdAjvzbv
         foeeYf07QLjSvWYeB8g5/ZUtxWtgJIJepbCw9SGjp369ZzjN6Yr9U9CC3C6QsQUnvtNE
         Jfhg==
X-Forwarded-Encrypted: i=1; AL+hErGNyYoDLBrO65YrBqK74/9fZkcFrF8rJpZhFt00e/wdSUp4JF3Mb6no8w2hUJxAnY01yC/AV9zHjVNMNd3dQ3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3bfHY+hzVKlSdmarRkguOKR1NFXnWRO5PLUaRD5BWcvjBuuOY
	yxIPU8D8wd34/LOMTQrsoSCmWORnRYA9ixrRpzobs4jnchNzY27PwKJl
X-Gm-Gg: AZFdTZcCMPl7bgrKB9lJnsTBHM8bNvT5ycnDFaE7SUExcjMWE2516mAaifcfG7HNPGy
	N4lTPxvlsB0cYAK5ZX4qrk9QloDCc1tMUiWLMzW2065qDeLbRuFEQB8wZzTSqy5KPTK+qC2u3ob
	iLzgUjeZrmqRqkqhFa6A2pAkckuevvz8nLYIAIAK1bw5KXIeUiFSqUIbak20j0quI1/ESZyxE9c
	6dJMN7foZln3BslCX+Qq0AKjS98ySwHPKtKwD6JTaV2LD0SHbX39duYAtfWKx7Eds+R/hzd/mcF
	4IRPuIB5r4TM2im1Qr9BjPFJ/00IU/RcIQVQ0G/2utgdJ1SWONunrQelvDJ6XR+0xKzEOSQPq3p
	WtB7l0FlZvvq9zhRkEx16eNSGfGG6qBdu0QXbR4zN3Sy/3EFbVihv6QvVo+LGo806cvS/ffKMuT
	m/eIYfFopkV0FpovZyG/DlLT4yBWlik6PW0Cd0HppMz0X1tYXadGiIhSKBn9FCeyIdsAqe07Z1G
	dKTCJ6dpGeW5WDrw/Rb8bcfwYhFiEHgNtuOvBKOmttdmFAcouR3uSrB+n2gxNnelXbWg2xJFoUy
	Ikb9o2QYyxb/WXGCNKeUnMIRVSSATWyvFRtXZqhOLYWPMngLRVVICjoVgAHldIVpxK/dfHtcQPG
	4Ext5Qy2Oc60cYCTiEtS9Kt3wTb6dfBP76WnCBhI+gsB2qzXiqXFan9AXMedvneBMgYUcg56Qzq
	/s6IEDb+M=
X-Received: by 2002:a17:90a:e7c1:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b93133181amr1324460a91.8.1797325928261;
        Tue, 15 Dec 2026 01:12:08 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934a153aasm2950514a91.1.2026.12.15.01.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:12:07 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn
 is missing
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 20:09:27 +1100
Message-Id: <179732576783.7.12781819739817932559.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: damon@lists.linux.dev, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261215090246.686895-1-lienze@kylinos.cn>
References: <20261215090246.686895-1-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Tue, 15 Dec 2026 17:02:46 +0800 Enze Li wrote:

> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
