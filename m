Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834663;
	b=rNyAECmhozoK4TTvs66zbGJhr+FrolelHrdG15vqfYbwTtHfna95WlWMVJj67BCxANRM
	 DTde5DXJB4MTVFZxqURBP96tktbgQTLXD2aFylZanmFaW8fhwzRoR5qyu9yMZcDQVDnxl
	 a9NxB3EjY754fpkcm7T9kWGUx3y1AlVIldfvJkeeoFfX6xVVzhkwLWaHfvi4qQJG59/Zw
	 ygI2gz5EaOBIir2xG1LJnx+ijS6Jgo1fGRY+LB3Db7mjAG00jxiv2zCdD3UgzZwmjjfSE
	 GNx6VSr0RFAlO0mma9Wz+QQc3vwBIyCHfHYLGvpxrVpBA5Nky4fN3Y3a6x6nIWXQEDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834663;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=CeoJlDyMqpWKsyBITbaLr99LLApIon6K0t0XVcceFlA=;
	b=iQKUkx172hwPfgtX6nysQtBCkkSqkW1FC9D2o8eKkUWPLMHfxBQT4hlynUnewW6SnXhJ
	 X5EDU1sSNc/5p4/MRChGae1ROx73jiPsUM+T1+2cWKOyubvrj5w1lKIrNaPnJflyNTvOx
	 FX1qpd2WiDLSatDCj8B8/1djirAJVA4Q/1px9iCzJme13mc2xrB1CLO5/Se4pB0Ezasl/
	 QmwIf6/k+2nivv47cb/brqpPnPMhQg/I2tOemfxhmzogAjRLFhnmgT9+EVRp4NddlVHiG
	 qYrv1v82gAbiWOcytJuNycw73456sORUFas84wK1Wp9u9G0ICtMA4eXiv53m1/w3t+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=cx2TMqKB;
	arc=none smtp.remote-ip=198.54.127.64
Received: from out-zbxj-a64.jellyfish.systems (out-zbxj-a64.jellyfish.systems [198.54.127.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE43B606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 20:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE43B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=cx2TMqKB
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k1FTp4vm7z8sWQ;
	Fri, 01 Jan 2027 20:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798834645;
	bh=CeoJlDyMqpWKsyBITbaLr99LLApIon6K0t0XVcceFlA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=cx2TMqKBEHLyWkAQ6ybyCfwyfEUFujp6uaqAjE4M9ndViD32y8Mvb72CMVwz6nDmX
	 64G/rD85D7Msb+qY14W1vUzpIMJFNKlQBnv81HfoSmKDUy+IWpeBDRlBFTSiesMJkZ
	 R9el0OBjqHwE+i1ULoxx5wRGW7suFNrJ7ScY8kK6WSZ5WaCHQeJKzAJTnQ4AzBD189
	 iINmUZdYh4E4oM234vfCnSP4DPBhdDL89AMddLn1nUi7x5bKPOF74GRqpWsAANe0q7
	 ztrynNDnVJz1LafBKu4RcOKnwg4KdVz/v6y227NKxOXQd+Lhbv8EjjmfVuDYC1nLsY
	 wXJqMf8JCkSxQ==
From: Tianyi Chen <hi@tychen.cc>
To: Xia Yan <yanxia@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
    linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
    Alexei Starovoitov <ast@kernel.org>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
    Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
    Emil Tsalapatis <emil@etsalapatis.com>,
    Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
    "David S. Miller" <davem@davemloft.net>,
    Jakub Kicinski <kuba@kernel.org>,
    Jesper Dangaard Brouer <hawk@kernel.org>,
    John Fastabend <john.fastabend@gmail.com>,
    Stanislav Fomichev <sdf@fomichev.me>,
    "Daniel T. Lee" <danieltimlee@gmail.com>,
    Gyutae Bae <gyutae.bae@navercorp.com>,
    Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>,
    yana06070@163.com
Subject: Re: [PATCH bpf-next v2 0/4] bpftool: Insert TCX programs before or after a given program
In-Reply-To: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
References: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
Date: Sat, 02 Jan 2027 05:17:16 +0900
Message-ID: <179883463688.367637.438753109239881221@tychen.cc>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

Hi Xia,

>   - Test the empty "dev" case reported by Tianyi Chen.

The new test caught this on v1 and passed on v2. I also checked
that an empty "dev" no longer detaches the XDP program on lo. :)

Tested-by: Tianyi Chen <hi@tychen.cc>

>     With the proposed change to is_prefix(), "prog tracelog ''"
>     in a JSON batch aborted instead of returning a JSON error.

Are you already working on a fix for the JSON batch abort?

Thanks,
Tianyi
