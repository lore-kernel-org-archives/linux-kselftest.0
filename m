Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283326;
	b=tDikvs5YZvaNgsjnHO+R0TgcinyUG6s+tdDaF7LnpK3i8ZGTfP/FArrP2tanwNJVOkJ4
	 qsVHCVdDC60S8Iok4BNuoMlIz50j77L4qU9XpOfuKVCRG6Yryhd23k1yCHmzR38qWyEP1
	 /zAJ5Z1HG3nUpOolUvTRhl3u0N4NNFyIGCdnNvmdSBDYQCq/os87uQmRH53gzCzjwPf+A
	 V2b7bFWuz5ftDGqn3nnox9dZ74TAoeWejBqTUdBYO+botUCOMwr2LqtycAE8sYj9Vg+rV
	 LgYJBdHrCjWnbix4dv9bqg5AacOy4IkLR3vrwS7WY9/L+C4PnNIzRZU1snI1eH5qvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XOUgku/7D67aogmxfwaS1sFs0Eek79ayZKUmBT4CAJ8=;
	b=jC8y0PyQBep2pJ8nVnYLToter9P0QYw8VbOwGCi0+9C4oMx0qQY1FaYVKYWrfSAAkE1G
	 nPnPj7hIOlYjIUgQSKfjp0MlkrgHr8D9y0WafnuiSD4BqW0ZcvWSjWDf38tDYH/Tu2Axb
	 iQ2ZaqhBGNdf+bPC3PUfZ8BPKF2BoD2Mywso9fUOrle3ktQ0gbzlkTmmtcKijxv01/TCx
	 ac2tytBnQ4N+v0UZfsreITS0jujQvN3+2HFs9dleR7Um48bIozOS1s6guWFc60wvrR0AU
	 yO6iBOEGMJTOs5rfsPfn1GLcWhnkQOIqQDo68TCwVx/X2FtEW696ZrTe+4Xre73tgag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Ls5zNjes;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A002606A326
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 21:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A002606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Ls5zNjes
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so5567809eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 13:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283325; x=1797888125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOUgku/7D67aogmxfwaS1sFs0Eek79ayZKUmBT4CAJ8=;
        b=Ls5zNjesloRHBbFUv8a/L+0o+mBUl5O4pTURV0+paBCPG48qE7sd1FbFFE2/EXfoOU
         bPM8+ebZG6XGyioJUQ8zuYCn5OQjecKXHaNDeNJpV8mw3w2uFGshM7VQlKa9ug4gjJnv
         vqqO1Hm1bb8C58u55S4gRYhfm+yGW0/Wh06n7liVH1R6yUhnpT/3VeG25eG7oe8KC8Ms
         /x+ReEnRzmpf4o8QEZqdaiEnbOL+nM/ygLBuCsVL4suho2QD40yIHjGzaPanZQP4FTdd
         yqnCbAYi+opA6yISMqPNnEvSbjKtWcHPnUklCOXZEpIhlZ9/57BMFg6daMsQ51gFGtoR
         OYPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283325; x=1797888125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XOUgku/7D67aogmxfwaS1sFs0Eek79ayZKUmBT4CAJ8=;
        b=dnqtoiSNhD2wnMyMdxdjCgK6g+kBqxI/NTvjn+ffK5GwJh1/38uKcfUb9/TqtkC3AK
         mxB7hziLHaewOSVysvWRdhhlEgVt0GD9nW8T9NoBIC+KGnkWeSzWFI++6rczBkN8l61d
         r3bD0TrsuX2ct7PbzFdZPzi4QMj/C33byn0fzbwly2UNzrI8q9rxm2hk+VMWDFu9Jy4K
         lUcF16DtnEqNOvBJX0Gtzm3O5qsaetx15LEPJhCeoPAt4X2afTqjvoWow2wG3oBmzs20
         OFTou59srvjh+e7/FHhu7ofpkfGnFHLgIGy/gTKjJ8mCZrINrHBxFXUmXSZD8al9ahD9
         IB5A==
X-Forwarded-Encrypted: i=1; AL+hErGzWYF16ITfCmKMTLwXPIww6ZynpyXS1y9BhpsaqmiugultDHHhHP8e3izhhOqlIxrMYJ7HuEO3xapF0VkBSCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjrQ0N8OLbDPVztqUyiowhIxcfYwSvVrFMaNlvlR+22bDw/0c3
	yC8O8+PtiBZm8lUtEzzu4SXGacMhwf2+8tfUgUcgn3l0YBJ1eEa3KXcAJ0FEkp5Fgzo=
X-Gm-Gg: AZFdTZf50i/Fb3+CDcbtm1B+HKxOoNCVoNoRS11QZ2zAp+t47gxHMCAxROKj5C2zChz
	3HUM5NzItj0+aRynyB/HnLRP0MSu6wMgojaivmtp+D0ZnOyEEzNFTBHS9FqW/DYtRup+a/VbkIL
	ymI83c+5yWxMI7gtGHZ2V6J2KfjbyCk8ovKtygPrOuakSEpX1M95ibrcDS0HbHNL79lIp7RBUz2
	V0IcrK5XcvOr2IABfxxeH7phndQqQ4xVx2PiSvd37mCwMgKTIQjyTRQPPC4nHfq/jc04FxOnYQy
	7r6tEnGFEW/wRAXZyug8qvxUKmUkJbnw6r3IMKxdibTiS5z/haawNFrK4nPgCDCPDKozfK2u9H4
	wBFKlqcLCu5HykWboNn7GqmoVWZqKNK/B1uf4SHTQ8DFM9v2YRJAkdApzBgnq1Bb1eV+AeB5HcO
	WK+XehpYiChEWDd05SesU6H5LPj8HhaE4CJwG2tSC08eXrifu8C7VzOD7osKvnVEvk9ipRCGRoP
	r4dK+TAMMXq4fv3JTeBUx2TujQ0ANNhfzjnr30r2C7FygyN7/I+goW+8fE/CeJB9P8WApMQwWSz
	lFjG7+R+C5yZnUF1hXPLsmEs9xpw6HFyPHGib3iiYrZZhp7LdPzfytntrjvPXNglJtEsqZvFWZ5
	L6L5YXV6PBGCGMqpLGUjgfKk+NRU=
X-Received: by 2002:a05:7300:b505:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-389f63c86d1mr9909263eec.17.1797283324834;
        Mon, 14 Dec 2026 13:22:04 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm33359968eec.4.2026.12.14.13.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:22:04 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	willemb@google.com
Subject: Re: [PATCH net-next v6 07/12] amt: send the AMT gateway control plane over IPv6
Date: Mon, 14 Dec 2026 21:22:01 +0000
Message-ID: <20261214212202.1962680-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179627240022.3146.8274048803110548214@kernel.org>
References: <20261202043200.286260-8-omar@blockcast.net> <179627240022.3146.8274048803110548214@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 03 Dec 2026 04:33:20 +0000, netdev-bot+sashiko@kernel.org wrote:

This is deliberate, and 2/12's message says so: control messages pass no
netdev, so they stay out of tx_packets and tx_bytes as for IPv4, and a
drop after the hand-off to IPv6 output is not counted in tx_errors.
udp_tunnel6_xmit_skb() returns void, so amt_send_ctrl_v6() cannot count
it itself; the only way is to pass amt->dev, which would also count every
Discovery and Request as a transmitted packet. A lost Discovery or
Request is retried, so I would leave it.

v7 adds a comment at the call and no code change.
