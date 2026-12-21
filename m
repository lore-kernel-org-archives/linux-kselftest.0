Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813171;
	b=4VRAcFxkrEnQiNrjHEu2fw+2yXTMOub2VIB/l9ryz5bTc0k7wPwHmvCWm8xD/t/zZvyt
	 ndQF3oaDhkk6V0tV6XLh3VLoLcKfkx7Z5oCwa+HIHJQfmlM8Bb2ngL6VuKwp22bLsEZtz
	 V3wsxbYPP1MIanMj7iICv6kpwMdg7EvLs0IpQeuYV8V24FobnM7TCT4aKLAgPr6yg3CJC
	 eyhaQu4S8/mZyVG82dH88eex+8R0mgw3Ze1t1O8fAJ0RuDmWIHjsqeIemuMBPiQpG2mMt
	 FLB+NevwieEvTD/44QyNf4qvDUGCKJI7etluZG7XFldExf7s0tVKPQvHG6uMIl7THuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813171;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Envelope-From;
	bh=4+RDz5pdWkGBboRmAHvR9MGiFyGQ5/RGAzTH5SYFE5U=;
	b=DtRusfjGTq48yc6FH44jmVN6g+vwGKlyKq75u8vCb3kifhk0hhqdhCpNHLg32VdXwnTe
	 ZGK++H5vrwhdPRVT+EM3lrkTwQuxNd4R8M8nukQSBIp+t7aT++nNYlliqE8Tc8lD3T23Z
	 uRczWEbXPrksPPdDwH12Q8T74/w6KeP6p5bdGeDkFGreD7KdIMzLxc+BAdl5flgnKD9zp
	 qvpSzNpwylucIbqJRqvlr0OJ6a0p/QZC37M7iUNN4nSNvGWOtVxxoLIIBc+zRI5/RN3ci
	 ZA3bp+QHjJXDP6y2fO/OwchTwuBnEy3DkEZV7OR7173Zj+VN6acDxR3gcUvUH/R5Fcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=CI1xWo1m;
	arc=none smtp.remote-ip=198.54.127.165
Received: from out-2z4y-a165.jellyfish.systems (out-2z4y-a165.jellyfish.systems [198.54.127.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0422F606A32F
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 00:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0422F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=CI1xWo1m
Received: from [192.168.77.149] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jszjm3pv9z6tkM;
	Mon, 21 Dec 2026 00:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797813151;
	bh=4+RDz5pdWkGBboRmAHvR9MGiFyGQ5/RGAzTH5SYFE5U=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=CI1xWo1m4cUvnDi2VZlfSo0ksTtNX0bTaXTxIYl2MO68EVPZUjoAA897UeAsqlT3u
	 IwxwPXEG+AZ+2O8oQNBTap0ifFeenKTbewNhtcdFPjszXp0WA6dXxnPeTZSwu2LgVQ
	 x9yepDRxTesEigpKXmPsovvS9pPIXVMU2hI3GCRsGWNzm3KWkORdAsioyXmgxd/zJy
	 IjKafPIObVH/O/h1eh6Ej6ciGNeO3Z4+mNExinWZpH0QzGqT1qs/zcPrUSDm7fM/Yr
	 5Ixdvb3vhx2mN9dn0tJw0vk68btC5w4aBA7KaIP1MH7YH4hoaKg0UML5hGGs97gw1B
	 pa9cQNscI5KMA==
From: Tianyi Chen <hi@tychen.cc>
To: bpf@vger.kernel.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
    eddyz87@gmail.com, memxor@gmail.com, shuah@kernel.org,
    linux-kselftest@vger.kernel.org, qmo@kernel.org,
    ihor.solodrai@linux.dev, hi@tychen.cc
Subject: Re: [PATCH bpf-next v10 0/2] bpftool: Use batch lookups for map dumps
In-Reply-To: <cover.1794380384.git.hi@tychen.cc>
References: <cover.1794380384.git.hi@tychen.cc>
Date: Mon, 21 Dec 2026 09:32:26 +0900
Message-ID: <179781314658.375865.8683680105133117276@tychen.cc>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Envelope-From: hi@tychen.cc

Hi Alexei,

> RHASH concurrent-delete correctness requires "bpf: Fix RHASH batch
> cursor loss" v2 [1]. Please take that kernel fix first.

Thanks for picking up the RHASH fix! :)

I gave v10 another spin on bpf-next and all the batch dump tests
passed. I also tried forcing -EAGAIN on the second batch of an
RHASH dump, with no difference in the output.

Thanks,
Tianyi
