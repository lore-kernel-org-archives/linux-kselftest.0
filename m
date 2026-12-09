Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847565;
	b=N4rF3MLcDbujoUKlK79rAGoINHghQxBbgv0YFGWs2v8Qa/rrpmr9tYnwN/KkkWhEINdf
	 tfFEvBcmr6urY8T5CwtDTyUMJAv9Arl7Xp5PASue9PInTZ2gx8A/BdIhgABNbt5ab72Iw
	 c9jUNEp2GCrB9wF34vUsxeLTfB5gETmIg/w8Olf+GuJtra4/v/49UL94sULTFbjNU3sfO
	 2q27zc3/nlqK8ECtAhpdAU3M3mBdH1o5HY/ESsUwakC3xBo8dkHpV9j32SVOr6TWYkk0W
	 umlcMjsUc24e8/+/IfbN/aVHQeshE7y6eui+GfrT7SWJkTx4sjNm/hefFqyNf8nXqQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
	b=rPTn8HRC8JdfrR1PAtU1W4X9FVUOjAhdFTipD7TowNcsTUX48yOl3rLAIM/HGdXAbiCV
	 iumvGPxTDhkT5ryr/2vuQHQhWl6WyQKfjKJld9ypmrlBRw8Yicapb1t51ZoMVS6zjPjzb
	 g7RPVBMIhR9XcI3gAH0N9EGiqMqxhWa+eN+NOM/1Nppejns2gKC71arzwC4pJ6NTPML/d
	 HJ9gO5vZDigmd7ddQSLtnzoeBwnehnv6nq0gJ0ZLmkqwrDJHVgv5CmErhy+nJP1iMfYDK
	 Ng8dFzhk1JM6VAVP4k5hZHrCszAB9kXA6LD1LLcEdq10PjGhRGQn+biqTKHTK370R8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=c473jT5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D053D606A325
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 20:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D053D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=c473jT5p
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03920c477so9443535ad.2
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 12:19:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847564; cv=none;
        d=google.com; s=arc-20260327;
        b=n5CrNAFTvbOVNfn2UBq5JZdWIFLrl8W6ls+6LrEKoGQOdcPXZUHENEhorQsTt7KzVy
         keUtTUV+M8rzUF/C+AiSMDyx8ckv/s1axrcs8a26BEL+5Tij4xVRPLO6Dp1ETZb6JrEo
         gUC5sqzfzmizLiUgoXmVZuOEfKkHpF3XGG4iPQ+eRL6FJ/s0ut+aUqeUpbT7CJiiPmKP
         d+gruKkPc/pEeKMjwtOjFpcTz4JuRoQuMEvk4JSdsJZDuw0vvt1E5j0TVBXAhlooVdeF
         toApB1LEdEVLMRW8ZY5TBZhwjBIUjd1t7DhmjEzA0OZ6s/ak2JFE+BjUN5X8xj3M952t
         MDmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        fh=4s6weI3hX4lM3icAT9A82N4EUxuPqiA6/SPHWbeiXLY=;
        b=SdaMrBhMHlP5kwXiiRb8CXEo+m1Iheo+pr+AkAcLSWAJmKXsvnc2sUmsWv8HFtVMgH
         TA8fWtiagOpW7FzDvtYAEBZxeh6b1Pu5ICYdus9TsQm6LTfmVki7FT2jdoPdfL69fp5n
         cU25U7H9QjcIUPm104RULhd9fROaGnqhdr1uDvlODfYsOwIC3WlZ0aAcK5UM3ZLLz0t0
         zwUdKxm1l5SKAVhjhZ+BwSCm/ARJMFd+Y99zuFYHt9BTxwS0ZYYKIY2yFwZmc9pvufRv
         xD4sD67TS5BwiMLWy8wdA1ptK+jcfQsVkZ4xk+saI4sFczske3+dOv+/kECAKhuziUQH
         /0bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796847564; x=1797452364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        b=c473jT5p2pZYiFYPOD6S2S8sPcjDgrk8cQ19LfkZYipTsYV/5OpiMg/bVK9ZwK6rHR
         K+B5m5drkDv22bhW6y9UEeYAPGbeNpju7JeW7TQbcwotJuBfh9HCStaddfWD4bU3VZIa
         yJQkmZaIYb2zYsUBIzg9+ZbbArWGy7qPvgDRAKlj8brT7RloAolxZuCEBjv7NwjzQwC3
         ozNhGhJAiyyIdL8QCwevWRquCL8EuMLJzlrbRyY8zokLDjz9h7zcodd/N2OoNE5P/S1y
         hMzRbJAMK8R0FiR2UfxiE4GEYfpgHtVct1eaX2QPOfMmYnJQQU6v9/4qYtwKY7MmsgBE
         VZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847564; x=1797452364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        b=u+UnBUEH/9dOyv8XaCOWOd4JF77DodXjbG+Q4ksnDRuL1I0FfhntSl9yxVf6uLcjoe
         cUX9dpacDR/6rrJ6LqJ8zcsKCIEm+RzbobXCT2ETHyqnGm6vUujUGPcqcUgH2f3IiC2w
         KHwArB5zepXGNETLeLxexyxuxFF4klRpRjA5pcbjNdOo6nM1CMHrMC0EB09rpYRIrQX3
         wsIvqne7usWOAkdYOR4R/T39+rrrZPXgm4BVUEEKA3djqpbpUcCgn1Q2orof7CS/YQ91
         C7/WdtKnbFn8GQMUs+U9wyClCqvcwNLqn+x32yvKQRVDrzuwYHfk8S04qhDTKaT9si8D
         h4eQ==
X-Forwarded-Encrypted: i=1; AL+hErGnaU2lI8co0ikFLFp49+XFJfaPc3Z4tMHQ1KIia4lBwrw0YP7asFi3piSU760oUR+KC9HerZg61Lqw0+KVXew=@vger.kernel.org
X-Gm-Message-State: AB4q+uET1uMVXYCh8mAK86TrnMTH2jb2cAV9iVoG0cKLYgHteQQRdP4u
	c/6jfvgNiLJNSdlEfPANNWBAq0tt2m0XfO8l7zUmiLBUDLe7YgJuEjLCsxnJBkTXAOc8huDmMEN
	pP3ieHovWucMH4HF+ApHwmVk3UIJXt8VEPS5G7QCGA1g9D5qowD0zCA==
X-Gm-Gg: AZFdTZcDFhtSaGEl4LoIM19Kr3NLQrWrk9Nek3gfcgi+JBFL0OLxUEH1BpRTbemdEjq
	1ACcYlJYp7v7zY68jPdvcG4r+S1+pFMJ7xHOBaDRTzzkVUIE3K4Xgqs7md3iC1ud5okV9xNVjcZ
	AVmOp37S41WfiDNgIwwhcg5n8QheHYaGdBwcMNy6Lx5vB0Ifao0bJAhIYKBRhz1jEWpXnA6z5Se
	vGIzi9NmwDyuYkUK8/bGezL7A+pRmaFfqwS2SeG3pKz9alXnsaTOUTXVvjrwwS6F2zlFg7RMGrW
	CahfFNercShsj7SZvTRDsDPR7/kczQGMyDkYVytSn5Pq0QA8UbaW4XWQP1Cyx6Rjq+qyoqoEkO4
	I53aCJnQhISlitelxindKm1JACpQhQZfpFH1ryLakBJCcq6hd3KJU/wHKpezWBGlrYfAg
X-Received: by 2002:a17:902:f60b:b0:2f0:6576:2815 with SMTP id
 d9443c01a7336-2f42c34b922mr38269465ad.1.1796847564184; Wed, 09 Dec 2026
 12:19:24 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com> <20261207114433.2340643-5-caixinchen1@huawei.com>
In-Reply-To: <20261207114433.2340643-5-caixinchen1@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:19:12 -0500
X-Gm-Features: Aa3M54p2l8WDMy-AuAmfthS4_gazSOfs3anQSDo6sKOTBkN8pF5jp6qcJOFL_xQ
Message-ID: <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> Commit f5d0e5e9d72d ("selinux: remove the SELinux lockdown
> implementation") removed the only producer of LSM_AUDIT_DATA_LOCKDOWN.
> The type, the u.reason union member and the audit formatting case are now
> dead, so drop them.
>
> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>  include/linux/lsm_audit.h | 2 --
>  security/lsm_audit.c      | 4 ----
>  2 files changed, 6 deletions(-)

This looks fine to me, and we can probably merge this regardless of
the other patches in the patchset, would you like me to take this via
the LSM tree now, or would you prefer to take it via the Lockdown
tree?

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
