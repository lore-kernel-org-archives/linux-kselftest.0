Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272873;
	b=B3eZWp5k9doCX25JbmpJfeG9pSev3YlNKFHBMS3sDHuQtfqC299/aS55UgJdjlwkBJPZ
	 S5/ueI9TbWhUyA46z+F/y4UetXZfmAc2ZOqXy4TBr8+Cne2DNSabiM/FOcsu1SWatRtZ+
	 ZbNW+Y5ANx2TI1o45oc1h8KJZTFyxWdCUw1nnJVrfHr4yG/k3JgqmJQx9AQMVLGjOGz0m
	 71aGf7Lu0Ib/jPQPTwpC4Nfkt7D51KYm4idaGdta3womIrEb8fVg7Es9SvmAP/gW/l+ji
	 idimoZRq8GCeMEuEIvM0DuU3eApXCR0QvNBLl/dkwbWjVKMZms1p1o8v/sjNI27aTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
	b=xiOLbQoOr6WEtQ4JuVHk2eofm+ciYBocSR+9kSRh7FvEEVnY+YbHV9UvEgI4NTHZQm26
	 muiOckHHDp+3XMUgLB3iUFDkFMcAXiYxusKqCkyf8oLUNsCsg9X3UeVbhK+MKpwEmgYFb
	 5k0ORcAxjM6K2QGjvTjcrJPUVypEVX9nNybuPx9TYuhU6MFAbKLe0bs8We3ODXrhixuLw
	 tclXg/M3rZh1YuFQQ812+y9g/zFAtdMmD6gtrVN1EVmwf4pDIlyr5dVhoD0J+GVI5JVmX
	 ZRsT1Wp1sXMLE2y/DS7Krny1wYNX2RQtSQtLQeBalkBbY3DyevrX+uE0dhF960wAoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUCkY0SW;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3388C606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3388C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUCkY0SW
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso35751995ad.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272873; x=1797877673; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=WUCkY0SWrV6XtXqoZIwvlwxgCe3NaRacJqWztNontoEYqZryT+WLRASH/Fk887Orfg
         du7krwrPyhWUdv91wczH2nRAp+SHkMCCxAnEC5yBNq4uFlPquv7sgK0CTWx08jOffVlP
         XjuuyNQzYTLPhmYMHMJzT2ECPozMpGj+KFqPlN/Z7vs33W1OFjUIrG6m3LfT3VPrgzfE
         PcpmXIYNgI+7486o8cPhLO2uJnHKx/3g8hlfq1CmVdFggdFvrBfd5CwNCB+C93hOMDIc
         vU6fGjmXgQ5iu6tIHwUuZSFGC/yHZZouan/tdc8RDt75PQgl+g02Sf/oapepVyUZmZRW
         wXng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272873; x=1797877673;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=XQjFVy3w5xTzBbPTXIWjCj0CLQKoGk4dQOTF/7d6GCFlw8dNNL/49DpOue0LuaY7IG
         ct/VYThrIfmXY1Lx6EWSyuh3vOoARtfhJZArgierSh3S+qClY3kAf0/EQmEzX+UERrMs
         mGv+01VuDzeWSWxcVAPe54dTLljVh9u+CbBFCDSw9M9GWO7jYI1FyIRcZEKFOynI9cby
         6k58qmk5IKpwyGCOlulyig4XKXWQkTU3qNV0AI846nCq3D35Hxxz8hsUe2V2XEozVg3T
         EZLo4J4n9hQ+y35nszEtlCbE5iBfLnwFMnpNeIhhDsVBXrqRN2DwHmXfdrcUcRzbXXeH
         b/eQ==
X-Forwarded-Encrypted: i=1; AL+hErFrM+VFwDc2dywQLLjDMiDB8BAZePmDFfOwZKNi4RX4AYnxp69Lt5Fdu5GmsveCZEWKLL0aYLyqcwaMQgkWRdU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EOBsTNSmNUUY4uYmDs80+f5TCXsKrEelNRiZDWuN5BuYO4h3H
	xCB38KnoRyFP7gOc4HFDyvSTv3EFD+NUM8AknPPPzWHML6mcYRoRCFZN
X-Gm-Gg: AZFdTZf+oM30bOvStWSUPdebiVImTjG37GT7jEaihKU797Ev10WeRlJbxOQ2aXHVK55
	+P6p/TS3WcKvo1vx+ribucVzQEyKgSdPJtKaCluS70BpTxvVJYFvUd3i+rOuJC0EAK0Y0C7y0NB
	KOLBKwc7o1XL9gqhF7yYlwNHBeUx+s9cGRAULx8V0EVX0ZFhs+wavfRhINfD21SIH1VJXY99/58
	WDrS1HfwH5qSVie2+hRbOgPLTjdVe9xmx52vh+Pm9s5X3pRyjI937nML+dxHl2NH9dtbjeVcwKj
	+gSsX2U3EQRRUMaAt1tErxpR1bbsKp6VaOw3SsklcKGfmloS2rCGXbCq7yswytOj19pn/Aexgqi
	8FrLirz/AvF9pUbOF2n5lQYELihbLafxefu0eEAn0QoqVg1P4mltDm+K/UyLtCnwk8o7XIp8MUF
	X6dCrBFi3QP9r4bpEJi8ut5MALOQRbxPBbVVm4AgT5i7cJ7bf1ZhHdzmmupDdv792sf3az1wKhl
	8ldGsKqjmKjBCgBNhJRGsWEEfpipl+NGPz1YQl+bSpj5hr5tJJmGg7TE+jiTYG3Z7lXTHOLZp50
	ww6Mx3b4ayZodLJX982UNiU/CmGRb7DP8BJNa7CTqt9HXXL7S2fv4IMlZ7w5/NNvl2Ol0082g8y
	RGwqgJjo1oqir/HvGR+rfE8waN+WDBP0n/IHVcBpG0EZEG7QHLDIW1hwKP5Q1YAk=
X-Received: by 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr7302091637.12.1797272872494;
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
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
Subject: Re: [PATCH 1/2] selftests/damon/sysfs_memcg_path_leak: use common
 check_dependencies()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156988.109.16599159984299142050.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261203153215.733163-2-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Enze,

On Thu, 03 Dec 2026 07:32:13 -0800 SJ Park wrote:

> Source _common.sh and call check_dependencies() to drop the duplicate.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
