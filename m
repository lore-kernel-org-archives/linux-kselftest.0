Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796889503;
	b=QmpEI4WVDj/5+m9h+Bk0KUDdEZFV1quny4PZw/lFvSrQXggzUNeQNWkmzESqAilt+A4s
	 PK9uMgwBvL5FJK/VNkkqgzukB0UN4fodzuiYCLtFL0aaJSfJZYLvLjfwB3YnnjsrGTwxU
	 Ypfe34GqHiH7tNVRwHQ+0IEKdeHhHn6s67VRDwxqKTDge7H/LmLUTvj/ZLqE2MPfpWwCL
	 42DWRJlvPZMIvcColIkMyWmyX2AwnHHk1pXG8OqPZsMRvIft7ux7X066atkp4RK4K2Hlx
	 Xo50hr9Fyv07PSp3vvf5P2UEp3e5lMq2TiRhxFLAX/MyY/6xKPW/G5qMP64/bBylXYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Iy0jdNwF4bfPzMAHoQxqv/AS92VPgGosTZJrZxRTUzo=;
	b=pUEMX09bEfhVgPt7kQvL8STu561YkZOEpli1VOY/GAETV6eiTVfV7ApNrRkzqAmh7uZP
	 tH3qcjcAEZY5btbzH4iMx90If+RYIHeEXH6qUqck2Ylp+jBVwmwvU0pWvZ7OEoKctqcH2
	 yOu17F9/kaDLVsklp7BKlsmRV+1rRM6FX+3/7Q5AHobGDWmu5M0l2otja7ZmAJhQldHDg
	 KvDqNzTd0W0M9yLquL4SQtgZifw9sRwfKhxRLSEday9TeKeGGXNBYS19U4qkn11rQWWIW
	 ZBmbiX1ERu9M2KoZru2ZF1euVCqObvVUZD0m1aEohxVhnzOeEaoHDWwN3rcK4ELmERA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=XwFVUj2V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD89606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 07:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=XwFVUj2V
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b335eeb340so3646727b3.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 23:58:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796889502; cv=none;
        d=google.com; s=arc-20260327;
        b=rFdKSnP4w/vrtWI0RI2iQFXXFBHE3BzEyLLSOcl65yQdTtGkws+4HMvsk6pGTUX3wM
         CuvHQUiC0U06BiQeeK6v+FEnFIBSz9vIy1a5cKglgMjabeD/kbEuvP2bxgK9ZOghnlYS
         kpepj5SBRjN9LPDoA9P04xkdQPWD9O7bJenXoqDDLaZdZRc0O4c+ECLfpYHv09CgXRqi
         g0J9dQ6B+Mg0L7yvbygjkipw+OuxXRUKhXxnKLXUmCkABJlFlqiOM/O82jv2ws/UAWV3
         ZSTDWEEaVYIoVog60+xoZPuZM/lahEdnan+X9Hmq10UXslhdBGZwi2V5rFER1abEGZnd
         uS2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Iy0jdNwF4bfPzMAHoQxqv/AS92VPgGosTZJrZxRTUzo=;
        fh=meAtCWCTdKL2dikNeAF4ezXI6qfrNvie5ZCgJ+ma3PU=;
        b=jXVIcIXo0X7qKQPgriySvDP30JuWzhVQ2vi+7bu2fiite/l3rvetjZlu/gQiDbd+kS
         NkmzdgxwaUuH5TIKx4VcyA1OKH4YuY+7vfajPLyzzcypf/yemWM/o8VCgtqEQVVzhVZx
         TrZdWusq5UZfYRQDLxRARrbJnswFJ89dWBujAh9UVTHQpWw8lUpTKtJqj//uQ4amg1ES
         ru/CCW9apZ/57C4nz8zFGBVoy+AfD02UaAbXiODrQnRTFInrFB+JJ+G77Uz2kwjLpVD3
         8okGsP9buoNxkbV7k7vsuhxQBNFBrPOGATX28VInICIeibymrd+p9n+2s3vPA/KFnDo1
         X68g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796889502; x=1797494302; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Iy0jdNwF4bfPzMAHoQxqv/AS92VPgGosTZJrZxRTUzo=;
        b=XwFVUj2VBWKKC5zyAbvdy220/tfRI3NRU2dFqD0EsP7Dk3LjQEFcJ72FrTTWYWwJrm
         5fYeUvFgqo3Rb5a5tXCVMDlHDqZZXZy22PuQdCEFeyQGbz0EMXda+vSB1H9bN5zqmRme
         L/LqArwubwWCHE7lT6EiiMLI/yoMDg5fRvZaE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889502; x=1797494302;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iy0jdNwF4bfPzMAHoQxqv/AS92VPgGosTZJrZxRTUzo=;
        b=SguqDQ2D29MgHFP11fMhF6Hz+geMlsmmanqd0rQVHHeH2J2dxCfPnem0wp//+g8llq
         a1pORThpqIoak6xSblGdG64mb2Qj10NG+sQTr7SkdjxnHDxhltA4Sf9kzi9xuuc+QYaC
         +iDyxS9qkD00+/H9Kv/N4r7nenCVgSqhKaLotbucUOhwehcbO0ZnF5oGXbAFwvdQPybR
         OIGcNSMQvR9WHNlCl0FZx2DDlEFM73+w5p6YK74738rjdTLn5wG4cP6U2jfRMK7wBzOx
         KcOPMl0qZiKgH3hSBNUFInax1PuWDm8gJj9dxhu2N+/11kXhebCwVJd++JgMGUwRtKkk
         Zv9Q==
X-Forwarded-Encrypted: i=1; AL+hErGpdeRO3+inQSQxbPCwPTQLi6tJWAEj/B7XwDByKe+X4mxR30wfS9lRcNCwp3k7E/tYBSU7igcDLhCgs3V+krs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Zi8OoxlOJZN7KTTodx4Fba0g4c3YnSjjtS4/D/7NaZGAnxNyp
	eC8JBDjes7cQHKKG7iXGuo6q/+euj5NFs+eKHiw7zLjGLto3cgjEX65iN/GeEgfw/AiRce7OvaH
	C25+78yFJGhA71BgTelK4VmIMkbQEsOYkmQTNJVVg2g==
X-Gm-Gg: AZFdTZdTOZVRD05WqdeXWFd37bBeS8vpw9iD4m0X3W8jhPCHVGLAqCKOQY8yEpx1fIT
	haw59j2nW/5l1JXFk9+uDGU/IxzxaPwokMyMfsHM+CIxq9K45RLT4YfZuYh4+grA19ZzPfbCTDn
	q0XAjeYZKKskdlda157lwrjrmYZFJlu25iNlxn+qgpuW4/xyXWhcoc+qAg8bFGpTK1is1kAeDh6
	ff5OjQhpKoDWoUvEsUZx7b7qUfmP3LdYm1JItdKAH7OuW1vkzRziEkX0jF3f0SyDTy2mNHQVSJu
	cl/EpDSYvzjm91N3PmZExJFLOYCvF78Fp+y3+bwJaKOmioQQRCCqk4dIGO7PVUJBuqX9bKVVPv3
	6QoM55wyaUVJ4gvazGDwprMh1nvaeQr9zrzistwTxBcDlu7SCG2zW/1byrlo5/wq6bnOWPvGQf6
	buVEgmfbWVnnUuvxkoL+pKQt79MDiwMFlHMTR4B2x3HnM4JsB8Gx+tTyBycSUDtJdr432rxMItR
	sZPYMAGX57fPAa16G+qCnMYsmau2PjJt0Qt
X-Received: by 2002:a05:690c:e18e:20b0:8b3:2ea3:2fe0 with SMTP id
 00721157ae682-8b735b2e13dmr13385857b3.71.1796889502223; Wed, 09 Dec 2026
 23:58:22 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 23:58:21 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 23:58:10 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 23:57:54 -0800
In-Reply-To: <20261207120845.50000-1-pabeni@redhat.com>
References: <20261128-ktls-peek-v2c-v2-1-93d0d386a693@certik.com> <20261207120845.50000-1-pabeni@redhat.com>
From: Dickson Wu <dickson.wu@certik.com>
Date: Wed, 9 Dec 2026 23:58:21 -0800
X-Gm-Features: Aa3M54oA53c_zGQfjrPNaMNPP9tNnwMjuc8guJRoamnl7rTU7OQ0hE_2oeMC_RI
Message-ID: <CAFaZ9eqBG-maB3kGXOduTJLYp3_wkeF1qnDLhdCr97zeimYwnQ@mail.gmail.com>
Subject: Re: [PATCH net v2] tls: charge decrypted records held on rx_list to
 the socket
To: pabeni@redhat.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	willemb@google.com, horms@kernel.org, ncardwell@google.com, kuniyu@google.com, 
	vakul.garg@nxp.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	security@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 13:08:45 +0100, Paolo Abeni wrote:
> This is an AI-generated review of your patch. The human sending this
> email has considered the AI review valid, or at least plausible.

Thanks Paolo, all three were real. v3 bounds the forced charge across
peeks, reopens the window when charged records are freed, and keeps
async non-peek reads going once the transient records drain:

https://lore.kernel.org/r/20261207-ktls-peek-v3b-v3-1-f66fecf64a8d@certik.com

Thanks,
Dickson
