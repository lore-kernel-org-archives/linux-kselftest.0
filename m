Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797605524;
	b=LL8nQDnXYWmNKj3BhokTf2qIzkqpazT7KI0xQzfKpBW5mZK/OQtfXJQ2Xobt1NtwDV12
	 qsJ5ykxU2MD0gLZNoXBhLTNHVCDaaViJoPLciyI90yoCuRPepKP1hw0zh6vL/Xsu7f35/
	 xmv6RpCXyZIlCYZv+e4qCXV4KUcNsAAm7zFakCeK/vX+/8EzhGjOLe2+UOayL50tiAb3V
	 1Q4ThPgBHkF2k6NtRzlOfHSepIFqS/mZ580Oghc3dHcaenhpPojNGKyHl9y1WHOQ/btIu
	 fVBiz0eTFbJbFDDeZtZwjVCJbvguGzQUcf7h+bOD9O17ZOPEy/8bWMfmWOOuqoO6Rpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w9ZrCcoNzuDZ/oTxgz86SoA87eUm+O3clTE2cimVJHw=;
	b=ScCU8ZlVkmySQuv4N52SXE1Nn0yCyOwxERAMdY/4b9u0tSUUhPvGsfMRd++W+hLj0GcF
	 4/bnE+Vv6dkNtql1Efg0E6daMaY47MK+eXJk1RZ75oGh05JzzwTQDNZc4126oIqZBkHYX
	 N26sxuQY/xxw4/hFxZvzKOIbQSk/ANIvIQUHIBkhFiBjHFCXHS165Pp6sOxSF4tJGs0E3
	 n3fHcFQy6qaf1Flo6jDCc48hClCSF/ciZxIUbcTyilZFX44EiBf2QuVgKgyxqpNDE21ai
	 Dvt3SymInkJG4+nIjCtgXngz+JkEOTZN8dH64QrrVyo0XviOR0z7FrJ8bguVWVxEutA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=F9R8996y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD87D606A32F
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD87D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=F9R8996y
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55f5dd35dd8so20991211cf.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:52:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797605523; cv=none;
        d=google.com; s=arc-20260327;
        b=FH4rXMbI+dS8jrIWfdvVB5nXYi5CTMJCXcOEm9M8Rjm42UrW3jqZelVBYQwFbHbVZG
         D3rw41kVmVDArkPeZZaOOZQzsRAoE2pXowk9DdqrbwEcZeDtcAjZj01yPmdMlO09JQU/
         TvOO1n/FAxFXO9ZctCB7GFZKDmBPjVja4ECZXmzAklY+pSQg7MmUGHLPd/NUJ0/RqN2b
         sRlrmzME1Odltu9TOD3N23VShUsGw1qonvGYJ5azzQWX9Jh/jIENZLWkAikDEgtJ8gad
         cIq1JY1nYbguj/h7F9203LxQSJO5eBhhnYYXr4hGbUD1ZpYaA1jxQeKz0Bv/XgMxyh0n
         +GbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w9ZrCcoNzuDZ/oTxgz86SoA87eUm+O3clTE2cimVJHw=;
        fh=FVeNWHPts5D4r6j0aTvXDb81fr1NhQF+W64fMuM3Pcg=;
        b=DwZB/RFa79LbO2j/ZwI7dkBKVbRTDN+bYeRtd5GGPmpgfgj4xnlDq6R9L4kLR8XNiD
         XtnvigY3CEk2x4ch8j0L0iHmOjwu9mNbGNYGCGCPrwkAGoN4aIyYRRXd8B6Mbcwvr68x
         03EK4nIj69WaohDjFRF2jrNSEykLxfNNeNYj+18ORPT4hK/k/JVvOtQhZZ49jaiPEmVC
         hnmb9cWqgLfNLN2eYdpzGT3tEQTPnxwJXYlxn016yEJs/3EfNJ1LlifJQgxW+twCIb0U
         sUKzOz/68oX7L57fhDCaHun46+gPsOsdrr6pz3yfMqiDRzh9Ukz93RwIrycYbljF/QyO
         v+5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797605522; x=1798210322; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9ZrCcoNzuDZ/oTxgz86SoA87eUm+O3clTE2cimVJHw=;
        b=F9R8996y1Ib+u7x3I3YJQonKX7FN1b97VFOPYBl0eLv5XXSRDpu77LpSg9yZWFA2G2
         Bb6Xg5MJtdvAUkYwgn800KWAKWrXzpMEYaqMzX60vwC0/vllqRQOK+dBeQm3O80mqcez
         0B6lR8xWiTK61zoP9Hho1vxvInAAZdqeeyrAM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605522; x=1798210322;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w9ZrCcoNzuDZ/oTxgz86SoA87eUm+O3clTE2cimVJHw=;
        b=JwS4vIRzyo/t4fQS7q9sUX4yrJBgJJLFsxhWfqaU6Lkg6ZyJNYCIva35D1f/5lxkBo
         8pd7wvKtHsONRAT4lGzrIkHOiwgH6In237IQMm9zGqgspPPysbwnVaLmk8iW5Q23aT4i
         qVxm0B3QNRsTk8ruW3VTTbjm5zFTYBDH53XWWOJagsVfqh/aPRTUqwCNsAgRKiNpzzx2
         bOfT3Dusuk1I7zz51p3kR3ZmxQtWXiU8hSE1ZFpZbfJ2Rqm4dAWGtrHZhgdh+l9J97Vl
         GrFh8OWJWWAsyGNy9mZD20YrbtDsqG3sScBD2/bMoJrF1ppMMVShxfyYFLi9sr0VjaTk
         oGfw==
X-Forwarded-Encrypted: i=1; AL+hErF85hkidwiFItUNXvy3lsw0JnZCAPeeNbRRxlDrzGIJWKjzzlvTzXS8zNJpK5YGgEd/GAH2HSuUbop43mT2U64=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv39QBS+1BCwuEyrJrD7/X8iByiPnf3FAYxT2NKM0ABNt0dUO6
	zn4Esu6kEE9tWbxOrABLEmJ+rKcZNsJ5YjXFJS8VqgWVdqgUuANl/rIdMFa4l7glJB8rJxcAKbG
	W39Jcq5ALFaK/GWdtvcNiE0X4DPzo1tpAH2bcUbriOw==
X-Gm-Gg: AZFdTZfSZ5aBMtWEu+3WrUic2AodDneBZGl7Zi9ofZPE/Bi3+3PqpjGetoWsuhabZfl
	TP4Oqc4/j4LmC5qh2dBPkGAx/MubakswjCUeS2v2S2FtSGdiU6FQsMCxWL8ShUgtV6wFSuZ5M/k
	UPRLKwZwr+VbQJ8tuVUSKU1qARUBFqVQcAPYAh2PaUOmOHzDCf4UvYsYacVpGjneaqRQHd3Fxw7
	ad9ALVxft2BRaGc//Msc5Y0QPpxQpOL75mKa0Y+9RCprP39qHSpOhrEO5d+0SGr3rPV265QCakq
	oshfKzhRNV1E/A2L5DPQwkrHlemGIltpJorYVkeLz0gNWfZ8FiRhw8mYkFBp+INne8JmJnyDu0T
	Rgi1N56zdB6/NU1yFNTxDeKKyIfBUai5eYUk7SFzCCU9ltymlpFVMGbGIRVE4UwUGAW7fZRChxM
	bJogTCdV/JVyfs
X-Received: by 2002:a05:622a:1ba0:b0:560:1f7b:71cd with SMTP id
 d75a77b69052e-5605d04e331mr37865421cf.72.1797605522545; Fri, 18 Dec 2026
 06:52:02 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJfpegs3VUTFMsARxOWCpoD2+RZjL9=SNerKnLCCkPBod5D9-g@mail.gmail.com>
 <20261218032302.1339779-1-jamz@amazon.com>
In-Reply-To: <20261218032302.1339779-1-jamz@amazon.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 18 Dec 2026 15:51:51 +0100
X-Gm-Features: Aa3M54pagJTBqF_OkAgYzQVZ3SnVmCy6H2hnYxwMjzt64kLCw9Nm4UP1k2u25oE
Message-ID: <CAJfpegsJ8K3K+czATVS_N-tRm=o4CCTyCpO2bJEAdk-0veVdLg@mail.gmail.com>
Subject: Re: [PATCH v9 0/3] fuse: atomic open
To: Jimmy Zuber <jamz@amazon.com>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Jim Harris <jiharris@nvidia.com>, 
	Horst Birthelmer <horst@birthelmer.de>, Luis Henriques <luis@igalia.com>, NeilBrown <neil@brown.name>, 
	Joanne Koong <joannelkoong@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 04:23, Jimmy Zuber <jamz@amazon.com> wrote:

> - Uncached open+close, 1 thread: 511 -> 616 ops/s, median latency
>   1.94 -> 1.59 ms.
> - Uncached open+close, 16 threads: 5598 -> 7089 ops/s, median latency
>   2.69 -> 1.89 ms.
> - O_CREAT open of an existing file, 16 threads: 5783 -> 8477 ops/s,
>   median latency 2.68 -> 1.76 ms.
> - O_CREAT|O_EXCL create, 1 thread: 168 -> 207 ops/s, median latency
>   5.81 -> 4.57 ms.

Applied with some updates that were missed during the 7.4 cycle.
Pushed to fuse.git#for-next.

Thanks,
Miklos
