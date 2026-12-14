Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272673;
	b=y0KepJSM2VPkUq2WeMygcF9E/jlnk6Aih/gTyIvEW+0CoJE8x4u8SYHe0RXESVg/GEU0
	 fdcDHYVsPL3Jks6bXkvY1ozNyVuT1zPNNT6t/I/Mdxm7W8Iymu6SsRPBJME1Y2rkmbSM0
	 izT6y1QhMd5EhkoFtq9X4O8WXhyBIgseIZI2VFLbOOb41nzNF+TUaiLnqaqh5xIO1gj79
	 moJN+gkjZiXnIWFb6EHOru1IQ7wLl6OdfMQkUQ0iHXbJU29hqn3fOhBUq2/QJIC9DjvSt
	 +5fB6BEpJlGPEgNpfv6zQIONsjNs9DVvJyjHv5QYECT7lItDp9wb8wtwTiMkZwmKt2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
	b=vz0+wCrJTfczwmCVBT7AvQ/c/TNeeKloJlFrZkRl9XEqv3tOShXwCMr3J5kcMnMpt/ND
	 d1cR+f9hZypxuctcULpbWFX5TGsB4DzHOowlacWb26nCC/CUmuwEgZkRJncWtT+cXt1bB
	 EgdwKwORcHbUkfIccep4k5R9yFZ/rn6ZS5K4H1+rG7G7yJDQp/PoP89R2c/FBHUKL7HBJ
	 tmKzkNtnvfsc/qrDcvAIHjM0GrqsoTgtHP3UFkexa8k87SLgXq3Zmdmt4mrn2+H7OW3h/
	 YUa7mgDP3YQsyTEcbIfjl7M9dnYDoeujiBI/taurb1kMB5CZTayfhbuBSpsxl5El7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEAswYGL;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D862606A322
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D862606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEAswYGL
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd9779aac8so814234a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272673; x=1797877473; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=nEAswYGLrmPzjtlDOILMuqZBXdvPuPwoROR/3GPLi/sf/4oU25srCIHeneQp9ptoRz
         7gMwZJqCW43V1UjVY1LXC0hZSrquiGgnj7REevW9MEEj+Ig/46hrVi07W3zw1r7zG8es
         ZzrAOAYLMUkMI/F2+Xfee3IPVxYq4gIXJqmQcErFFEmr5deNDcWgZGmxIGdc3vG952og
         N8sCET8k3b21CrbRBjilo8uzxmfAo2otFXZveruX9SXvr64uq6utvO/wR8L+E1t8XHsU
         yI4wie6Y/16t0ezs1sllMtTXPfyBdxoFS24aeSIs6JKOBCGpnZrHY5tIihgunAcfRBSg
         fwWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272673; x=1797877473;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=I4EJWWKLBjHZCEcrBE+NxnM7WFyw1IGguHlyUKdUBf7m2IwHAz1z3v45kFAhHYU/NI
         4ziDpEPEKNofwGiMwtT5QIKmeyFHNtrX5WbBQSGo+iSxmSpQGkfmJBemSv9hbOARqRuV
         ko98yGF7m+SCBt4QjK0KTnNhS/QO9ZEltxdhTmhBS7hbk20HmUHm/7MJBKy2rjWXoxWx
         Ins098VM5amRGerMJ6KevglQz6R/E2Bygnco8RqAeZEDrh4bl3JZq0YPRmKyxvyCGNQb
         d2uuVW/i87+g1IO/m3AWlxY+BwOZDt+YYVu3Pnv0ochS1B7zmhF4Y/8uH9pdATw5Yexf
         x5uA==
X-Forwarded-Encrypted: i=1; AL+hErGlJxlrXbLI1qOxa4mSnRMYTQyNHgpjafiyn8jKAOY42O39MvtWQPWlgX/GCrh3sR9iMUFX3KeMWD7tpMDcjhc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JvAlnVDwIoonTU/p+vLEnyRo4P4Y1ltnDtrDYaAkoVsAvi99i
	qQuM6KXEzKoKUA3ScQSYml13u/sTuw9Xx/75JcbPb1uiBbn930ugC9dO
X-Gm-Gg: AZFdTZc+6Y4AczDp2/ZZUeVqoWg/64udRnwj5R5D7FdF//ztIr4+6PolZfw3Y4vCtyg
	o7BBn4MLg5uOVmNutTKN3XRUG2eILoyVXbVTuCzl/m6wb4RBKwtx3IAbKtY174dr0lE9E4SV/k5
	Bz9XxbMhszpmr/S6VgqWJ10SlhhAOKa6Gn5PdUZmfPmY3yvj0VsKtSWM9pucjN6nJaf0L0WMOzn
	eT8A9pdIAHde7EAp/9Q9VWQEc6c5weaL4r7TiWRnzPk1/WcL+QCvmaKsuHzmuPYWR87OrGbjw61
	co/vjgX4B7k7ysCCjNdh6Ezz4/cBrFWQ4loqY0E5PdxWMa8htRaPS/nmN14EdCdpvWcK+5TEffO
	Ie8E/kbn7iVzA/+HplyVhIptXHmKKCdfqEu+BFQho0K71qMpx1T+7TuqfbUcAQEoQ9C3GDdFLpN
	e3lL/YwoQQMYaeMNk/qmuG9x7cXPbZyLJ91x/0uZyX/STyuDYdf9Vab9eC3CsHq5HQCoY1wJGMZ
	8PIX+hI8FNUmkyh6TzYCns9VK4gWApa3Tfs/i6bYSeynfXhSHc2P6LDnAnCmqT28oFqpnSADs9s
	F1fkaGAYXfj7hCZPJkFKGTJi+w1K5F9dsGaLc6KVO7O4MCfooXoAYusi6bJjPB0hWbPkeyKVE2Y
	D7XK/p2ZzHjgLEVLHtvZa7kyZSRWI00n8zPDjWz+ySU+zZv8BXHmQoas1091gGi4twDlyNYlRK2
	AEVAJwbSg=
X-Received: by 2002:a05:6a20:10ca:b0:424:366f:d02a with SMTP id adf61e73a8af0-424367f1894mr4950218637.41.1797272672662;
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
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
Subject: Re: [PATCH v3 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:05 +1100
Message-Id: <179727156586.53.4795069381314079945.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-2-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-2-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Thu, 10 Dec 2026 10:12:05 +0800 Enze Li wrote:

> Skip instead of fail when fewer than 40 snapshots were collected, since
> an early exit of access_memory in repeat mode is most likely an
> environment issue such as an OOM kill, not a DAMON failure.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
