Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738456;
	b=OJxzk4DmCE3jvLRJ+Akw9jhry35kekzQABhuuQNKzbtpp+hkPG/2/W+jBygqnF+hPalZ
	 g+KujSGAQ+pvtRcLo5xLQa8ckZcvejmdB67gu+csgcQfNRZ/iVl6wk1oCxdRczMG9hL3a
	 3EJGucl5SehR/TQmx+ilnEl9zymK1c/NO+nuVEXVu3hDdZPv3AbqujP0q28BBpQ2B3OYI
	 VRb5Og/nTaauQiSdfUeXlp53YcANNQ6ay9fD+1SF0IzCOS5vF3CcCLwukgo9WLbVGNJo1
	 OUNpNWJ3lUXQYjjQSTdr3gIrxRkhnSXzbiFpOzhwuXn7fb8NWU0rl4AMAaXrHMfSJKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
	b=G76cPDq8pZSnt7Kyg5hQR6qfGNHKYbXuMX2t718HTZ54+U+p3cg+yjdhf/dY0uonIAxe
	 j1aUhaBX0IUFm6VV5BYpWpiD+Ho7a1P+ySbIwR9WFrEW6+SMxnA9wAHn1Tb8m1x/mrvFE
	 8icw+xBcEOrIv6sGxS80TLQV/BBXML/lWE6jHn/3K//xYpYFWSv62cgdAlXB+cWD5k6Ta
	 foNvuQJ49MEfcMHjjs8nBxa5JvWLUdrmct1V9Hl8c4C6WgLMQeQc6cNAk/CboomSCf4TQ
	 gw2jzyIfA0p97Ltd9JtKHXSndM6rxnRFvSHzHzssM8r6pWkrnWilps5/yD0DIahp1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRkZNqEh;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EB6606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 14:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EB6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRkZNqEh
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-55650fe1f0dso2458133b6e.2
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 06:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738455; x=1797343255; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
        b=uRkZNqEhVRo/pOau9zGeEBmiMTTVCD72vjQ0P6pKMa2fqs1+IEZ8NbeHwK7XX7VGUS
         GPYxbL5e380VslIOpWdeI/BLudVOtw/3Knl2HoNYDHeM9Os62ltdlj9/pUpF2I53r1Iq
         UP6iVG4phDnrI5JiYM3S+tMWFVPO5gURDwjkA0cMVzLntsG1WpHpzXCCnXbSB+ubxTvQ
         EbtCt5bWLD+VbFS5dZWVM2PdcgxuprSDGkMTFKlrBIDkq0X2ScNMQzqkIqQ7fHaCr5od
         zsBT+Un6oOz6Ih2PWQlW82FMfKkauwm89RVrp3cQnaJs3I0Cx77IoG99lxAZZr4gwHvN
         RMHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738455; x=1797343255;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
        b=yi50Hk9cnWYWyoVu1GakM+V1fEA1se/iRKN9+jtyltsdoB31MHwMiDZIjaDCGDBZVL
         rT/2nIvOLRkfAP5X2MZSbZCxl/2WGfX7N/urSWUgxiTXo2Bz0AUYSn6EAkQCz+rpHlhz
         KUks1zRqoO/f20LY3NlkHRHwTt2aM4qU+afuCS7Td2+n4eu7YKoxaGy9tGu86ahFPJwf
         rokV8Y0esfCqAjpxglBPdhiPA5W+MYj8ZqSQbgNJSYUeYNtBCjEd2Q1jpziLwVwu0rJj
         46g98xkeJgjWpj5mGNwJR6hyOzMdg8v7zIDD8I+h/u4MekwK5e5HimTgjgDAk4zRRGA6
         /4Pg==
X-Forwarded-Encrypted: i=1; AL+hErGRjGQK8FiQ+PR6GWMcJh99SnJAafHQxO1mwi1rnaYrbcX2BviT09xbJ7fUn5A2SA1cfQrGZsePqX8wiAIGKxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8imsQjaU6Pdmgyt3sDnanapMnCHNGKnpBNfBsxFy8t8AhhG5AB
	rruY/WKJN63XycRpTcP5aRj4SqJg6zYRQs16EmUISqXuzTtZiq1Eb/d2
X-Gm-Gg: AZFdTZcUg5mOIN1SfvZPHzTUTAYoTa5P3HzVxHCflv+TkueBhEdSTpTtYMcSjyFn1jT
	DmTF9vF9acRx0bHlB1khtXFqQRvDuillwMYZpu9hRzGrYME8k/mI12FuQSj+nR32ZgOncpmfOxL
	iyT6jvxDmK6Vn3O+QTYe0hMWvYu7TbKx3i5UHZNTa98AMPg+NqYF0jpK/5JsKyb7QfPIZmLf6WM
	8oMy9GQpJrwkfL1bjUC6kiH09qsn3+fuVH1sHP+3bzUZIftIvsIAdVVRIX+6ER9IbgRTGfWA891
	m7WKY8MP9rT5RJm6q0OFWNpPNQRzHIXBvlhyWw4VmhkHHQoH08On/MKfsQI9gDzFkMKPmb53yoU
	PMGfxyDAxBCMwP5fQmKHcL6PpZoSXKRY8zfK3Y4VLVspfT/Bo04Z5gWj/Z7Wx3sOmOosiUGvFih
	lLuRtYZNLrm6k8ywt0z3zob8uWGa4sJNFCsinRAzP1qvDONfczPvyOHn6IZ98zEb5qjTKvZ5C4Z
	pDlYELMsc//A6FruG5bG91s3SZ7gtABh4zDMeHWF0xjJP2hpT0Sa0Ij5AONAji2NHV+J3iJ/WZJ
	UaNNsKzDwh7u6vwC1GkY9FTKgtxvx6Yhrg==
X-Received: by 2002:a05:6808:198d:b0:55c:844:98ff with SMTP id 5614622812f47-57f207f54b0mr14375942b6e.34.1796738454321;
        Tue, 08 Dec 2026 06:00:54 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm9077427b6e.7.2026.12.08.06.00.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:00:53 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 09:00:50 -0500
Message-Id: <DNFEMH96QA20.K1JGIG413420@gmail.com>
Cc: <netdev@vger.kernel.org>, <davem@davemloft.net>,
 <andrew+netdev@lunn.ch>, <bjorn@kernel.org>, <borisp@nvidia.com>,
 <cratiu@nvidia.com>, <daniel.zahka@gmail.com>, <dsahern@kernel.org>,
 <dtatulea@nvidia.com>, <edumazet@kernel.org>, <idosch@nvidia.com>,
 <kuba@kernel.org>, <john.fastabend@gmail.com>, <leon@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>, <pabeni@redhat.com>,
 <raeds@nvidia.com>, <rrameshbabu@nvidia.com>, <sd@queasysnail.net>,
 <saeedm@nvidia.com>, <shuah@kernel.org>, <horms@kernel.org>,
 <tariqt@nvidia.com>, <weiwan@google.com>, <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in
 cleartext
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <patchwork-bot+netdevbpf@kernel.org>, "Todd Bert Freed"
 <toddfreed@meta.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261124010601.3995693-1-toddfreed@meta.com>
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
In-Reply-To: <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>

On Mon Dec 7, 2026 at 6:30 PM EST, patchwork-bot+netdevbpf wrote:
> Hello:
>
> This series was applied to netdev/net.git (main)
> by Willem de Bruijn <willemb@google.com>:
>
> On Mon, 23 Nov 2026 17:05:52 -0800 you wrote:
>> While working on adding support for socket-less PSP associations, I
>> noticed the case of IPv6 extension headers was not being handled
>> properly for PSP packets. It will be relevant with that series, because
>> it adds UDP support, for which the inner packet needs to be inspected
>> to set the PSP nexthdr.
>>=20

I fell behind on keeping up with later revisions of this series. How did
we end up with ip6 extension headers should be dropped at the sender for
all transport mode traffic?

The commit message says that psp_dev_encapsulate() doesn't correctly
walk the header chain, but says nothing about whether or not these
headers would make sense on the wire or with the rest of the protocol
implementation.=20

>> That led me to various other ways the encryption offload path could
>> transmit packets unencrypted.
>>=20
>> [...]
>
> Here is the summary with links:
>   - [net,v7,1/9] net/mlx5e: ring the tx doorbell when an accel offload dr=
ops a packet
>     https://git.kernel.org/netdev/net/c/bfc41dd2f61c
>   - [net,v7,2/9] psp: don't encapsulate ipv6 packets with extension heade=
rs
>     https://git.kernel.org/netdev/net/c/ad1ce01d218a
>   - [net,v7,3/9] net: don't fragment decrypted skbs
>     https://git.kernel.org/netdev/net/c/7a4b2f431908
>   - [net,v7,4/9] ipv4: icmp: don't quote decrypted payload in icmp errors
>     https://git.kernel.org/netdev/net/c/098c4ae912cd
>   - [net,v7,5/9] ipv6: icmpv6: don't quote decrypted payload in icmpv6 er=
rors
>     https://git.kernel.org/netdev/net/c/b9fe7a5d3164
>   - [net,v7,6/9] ipv6: don't send redirects for decrypted skbs
>     https://git.kernel.org/netdev/net/c/2cca0ee2bc1f
>   - [net,v7,7/9] selftests: drv-net: psp: test ipv6 tcp socket with exten=
sion headers
>     https://git.kernel.org/netdev/net/c/4eafd2d7241b
>   - [net,v7,8/9] selftests: drv-net: psp: test that ipv4 psp packets aren=
't fragmented
>     https://git.kernel.org/netdev/net/c/63cf85c4aa0b
>   - [net,v7,9/9] net/mlx5e: psp: tso: replace only the length in checksum=
 seed
>     https://git.kernel.org/netdev/net/c/2e45e2a99a7e
>
> You are awesome, thank you!

