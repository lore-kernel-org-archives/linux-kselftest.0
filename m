Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590851;
	b=tuW/AbiyQb0mrUxrFFmnzSy9nhM23u9D9pZaGPkcJU8kx1KxUUQmK2mtcOCLK+e2F8GW
	 i+38F6UTRXwgpd/QZYaX05mA0I175uSMqsi3riQudi2Du/gvaOVf85kVl4RDm5U9Usoxk
	 j4RIypEbpTHRFaMXfH6akj2wR8LAtsCP1srb/JTNodQhugtgS8y+YK1svl4MDcpnB4vis
	 MkcWLUVAtyh8EBd0kkciKJnoNMjfHsbQpX3bXe9yoBilOq+wr1vFZP3eRC70QFD8miNlL
	 6jE7IhaPBZNEmzxKtBFJxCx7xQstgk3mmR1Lm6jVa4ekNjF4rJFORzOK57YwIZBEKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C9ER5jJPukUBcLbnhXd2EKOnMMMmhMm/pasZ6KvxN6U=;
	b=BimHyyADF1nee8HSB0LEf6ybvW+RlT/jjfGOXaKmVEvYTx3PXz90wqUk1zRtp3YP3exT
	 xoNi3tVsTeTUoxNraYtFn5H7SoZg+OQl7wEVupPzSuZM2nBlO2tR3oLw+iW7Pg0ITo2DJ
	 WHAAWP0m3p1taFb98TTBNsWHg92wM+TsyT3GwaEBLtkR4mCuprIF72FJUFxCz2qC+X/Af
	 uwN5Thn6N1BJy/pc+fY85BwnbDqjjEGNT5/a4CI13UBKXC6OkAoZ870Le+ajaioVGlkSj
	 HIEMzCgpnYAiRjdgodUwlwLgyywYOV80zXiVKpsoNRyEPEtwNof0+oZqGcPD15JaztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="IRRvz/h1";
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E76606A324
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 21:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E76606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=IRRvz/h1
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5966400eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 13:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590850; x=1797195650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9ER5jJPukUBcLbnhXd2EKOnMMMmhMm/pasZ6KvxN6U=;
        b=IRRvz/h1w2jhUX2LrzSzHNcJCHp5GWHPs+odE3LILY4XQQPux9bNFTvGsWm6cyXq9k
         UEuWzp4iJDsBKDG4a5FCna2/ghm1C6Ao+57uIcC+WThZBhbFVM+f7BeRi7z0ZAPQlE95
         Iw8QqzJYPUB00aJ1sXFf/xJQPgohZA0799zuz4AAiEiq/RsxxfWtL9HcddIoueTNg94L
         RXa8hKJRtaq3uswU2KkqbEpiPAYEB+mCN/QNTBv22TgygiCDRwwlUMDaVvjtx6P+UMKc
         a7l1i13ra6LbF4iO9P9Evv0KfsrDC5pj+LbCC+nhzz7+jIZz1Xcz9oRcp5Cp/hfaTnt5
         8I1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590850; x=1797195650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C9ER5jJPukUBcLbnhXd2EKOnMMMmhMm/pasZ6KvxN6U=;
        b=gb5il9cvHHDBqnBm5n7d68Ag/gf1J9ULkwU224Aprrd81HnpavwawIP/tsLu6Wa2+9
         R6XDIrNUcy8/v/skUYwrBHv4i1pVFzWnKihStF7xH79ASzpMoaUmwNCAK76ciT8mMQfm
         9hT7og2bzg7FscCh781LiadcV4gcPvViNuHC6mQv9JrhkLpfWYJh3oaU3kA0TlOIfRsF
         gqE3vXdS7FLX1t2LSMs0vQ8v7kOzRgOJT1BQR1UbVkx6kWLT8up+6ip44Q88I5op+cQk
         VhfYrlgf2kKBh5Pr+iID3AouBrk74OpJ9WyRA1IHhwvNaYfvPx/QSTVw6l8z4geTBWzu
         BJMg==
X-Forwarded-Encrypted: i=1; AL+hErFS/WwLxnztNdfwR73K5cYRKNQX+eulRGOasd1FGy4OhrRQlVN+wSCyhAXVkFd3w9LlbKalUSTd9Aca+d7hcik=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnjYLKae7I2yIXtd7G4atVSHiZjFenIk1fie1J/NBVhN4Bt25Z
	2EZ6s52hc1oZAGuKgbnxdvWr0Reqp5mzNMK1U4iPQ6ghtqOPCuVsDgBWOJOC8U2F4QMcNsAwS0q
	Wh6/AVf29FB0ggjMcXvMbL0RrtlOC8dr1Sjkk
X-Gm-Gg: AZFdTZccTdaBupnlwbqlJoUxTa1+AipIKdWDKPaJWM5DwLn8GLRRG6sRR+E3Tmliwie
	yFH1DvEBl8zz5WNXkeOL/Lq9yWYWSLs58yUvP8Rctqpayxk7T2MqXHKUOPSXTX1Mmga0tUoXoNz
	zGQmWIJU6OZqBCII/F22vNZeTPmpFQdv/xMZK7QUe6r+UJUTIZXXrEt0LjSvU6HqcEBE/8R11/U
	Kc5I6JP4hEWGO4sR5GQP1n8wxKHSJlcWvB6M/myh+9pkmvadxM8ukTS3zwqsm5v6CLT2l8CTEkJ
	CWrqptm4puZcvDi1eQ9nSwcT10LFybwSuyBuyRGskcbRdinsJjWVvsHa91a8B/B8yl19wGUPWpc
	MajCi9ckDWcGgYwIRryqtM9pOsKQ69aq4riYu/fo=
X-Received: by 2002:a05:7300:d107:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-387520d28a0mr8396119eec.12.1796590849929;
        Sun, 06 Dec 2026 13:00:49 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875219ed2csm1331907eec.11.2026.12.06.13.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:00:49 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 2E4E33417AB;
	Sun,  6 Dec 2026 13:00:49 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Sun,  6 Dec 2026 21:00:49 +0000
Message-ID: <20261206210049.1022591-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643104959.3146.13111926631613838779@kernel.org>
References: <179643104959.3146.13111926631613838779@kernel.org>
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

No v3 changes will come from this response.

> The commit message says the new check is expected to fail on kernels
> without "ipv6: Use the selected nexthop for source address selection".
> That makes this case likely, for example when only the selftest is
> backported.

I'd like to think this test won't be backported without the fix.

> Would it make sense to reset rc=0 before the "no valid neighbor" sub-test,
> or to set rc from the exit status of the run_cmd "$IP route get
> 2001:db8:101::1" call?

Yes but I think that's out of scope. I submitted a separate fix in

    https://lore.kernel.org/all/20261206154325.791727-1-tmenninger@everpuredata.com/
