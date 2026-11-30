Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020875;
	b=tAxUIEN46mFSUpC0ZoiU7fIE5RK3fQPe2Mw4nFIBm7v6stS/Ry6LuRAvdlBT0xY7LKbA
	 IfZD4OW/P0zwfFTSxVrg1KRcDW/CZNdfVtnXFxZlcLWRFLrq+3yS+mDcecCttHExl4SU3
	 U6BJcBfcfqp9rUzyka4PyDPhbPx4pTwoYXr1eLf/EKsjFIS92cbLVdrM67gnxYRoSBSkj
	 OCIgcBHl0TJgzkuaaWyYLqhGF7NnkJXKl4PS7364tM6Fcc0k1t6vQQe15i4KCcCUERcDG
	 G2qzY5zYZSQv1NztAUgzQrpo6DpwGRNuZNSp/6+iVxzVcgp8a2cRHdnBW9HK3y32ZOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a94CZ35/XuSIHGREg7b/n8FjdjNlZ5kutCkPmV8JDl4=;
	b=rPGTyWtusISTiRGJJj2zXvUVADvSVTmggi6Bbbm3k0gRllPxFkLIVipLVju1p/NDAaoa
	 Ju2DwX1uTIGsMEwezB/34n2iC5HmX6uaUAPS8McFGR8f2jryPvix+Zc88P4xxGPgb9TVy
	 7ImcQpi4ORz7/a/L/rSW26y7Oz3luqmZ3W0Rm/csFrwc2fAGxRr5yzJ1NnvTKEgTcL/rc
	 7h7n1HqOzxf4tE038NOj26fYa5v7EHGp3LVMZ/M1gNtAlq4S0+bcNNIEx1j8zqePjKEUy
	 I9J1UTPj8iSOSHlJ7/IvSB4bY4/ZNKGq3QKvOq7hQ7Ahtd+/VXDrfhZ3GaZKA7vtNcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=mOhQ4sIZ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACDE606A320
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACDE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=mOhQ4sIZ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so13535663eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 22:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020874; x=1796625674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a94CZ35/XuSIHGREg7b/n8FjdjNlZ5kutCkPmV8JDl4=;
        b=mOhQ4sIZlVivt3svlCbt2YgC8UTIz+3TMaOVJdxubRZ9B17Fkryo3o8fZNGQk6euFv
         ZC/knylnONBnazI7oJhBSQoUia5deV9tr5oRIg3iT6RZ3bYMx3eZ2c7dPDpvP8Bpwiti
         qJ4057UDr8rSTNorILSernhAfa85VjFJnTqzPAd0RQ4drqD/j8mNW1YE0SIir/jOFdpZ
         h0zDXJDu5CodBjSeIZK+GhI5TSuRWwsS1c6jX/kwl3E5JfuuTKKq8I6xmZWlFTAagqYT
         9ibaNiXjCtDBnREMuaesivr3pDkb/jy3VDQX5NOeEihlzFJdqkPUNj496pN8lmQ3aI+a
         9DPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020874; x=1796625674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a94CZ35/XuSIHGREg7b/n8FjdjNlZ5kutCkPmV8JDl4=;
        b=PorBni2cF2U0MXqkvTLKa84In/1o+ZWHjOG6zNVhwFZpNBE2oFIUav/eiGulbVysVq
         EMe/WP4biLXCTSPXOKOKPkT7xjSJo5pvenVjMhw74phw7gfq5KD9RsvmJQJinJVolh+/
         0beud+EtfLrr5ztuIGZiF5r+XSuIZzR9BviGuTfPs9BsFU7kFSacq7fKTbK3Mlo79Zte
         cWoY97lqO6FlRly6szOjI1RVAfJd6uV2Y0RunzBa4iNmcT/NMfReP0qXESUPdzYUccvN
         Li+8ph+jGx09BEWEaFxPVvHcngViOr4KdG7j1To0kCPwCxf5KCLrC1G2wyn+gMi6qHT0
         RPeA==
X-Forwarded-Encrypted: i=1; AL+hErHuzIBz5UJFq3j2CX8lHmJGOknENC25fWFoh2oienNOc9psPS2a9UGlSOvpN6H7WMmkvUsy9hg7jvlp5UDDgvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hsUgGaIMQ/qQuJdFEs+EjC/gHM2FRI8UR7gCoN65zM5EPAU9q
	donzXzTIFXDvHrZNdBmjvyANUqcbETgeH3ASYayeby/oYWpJPqhIhhYOm5Kl4u66vQ0=
X-Gm-Gg: AZFdTZeDZXE+f1y6SM1U+5bpTHKX+BsO0zT0ZFDt6irrvrApC7/UoYHVw/X7o66eaap
	HnIyMoGHJF4lYM/rv0zwzhubUa0BYS+DW5FyBePZ2XRjH7pqQrbNi954x52RDFKzPkrF0tXWsp1
	TNVkycJbddYxZBj+JjrYLn2LgeWZtIsg74qb8frsZE2hcqahrbvtnoWJ94I4FHWSCWves57IUfQ
	s0O2iluJxrKO3tAdXomlQ7Up14Wzfn+cAzbEZnHdobnLjrUDdqhHkec6hmEwlG7MImC8xES8QOa
	y3NnjpQNE/b2l5KhCT5jR/H4SYTaC3uM3YrFzT5iYmp7/enOJwKgOTopNdTePY9qg6IbgLVKsk7
	Anh+wIbS6kbEBjIZin8r+lq37fndUmkGOcCL+wYushGxIF51retX9Z3WdApcUJLi0h7grB30G6A
	TdiH1KSVAn6vDbqmL9TAJGo8Pd3n9BtaVnK1AgyKwtmM6h6ejWGXCtPpyYeuVa0KClAGFrdrsyJ
	JvdzasvVgGECcSp8RGcbFu9vxs1BQtgQziu+nvXpvERvilSIl83gDLugrwkJmUr/QfbgbPtkvnI
	TVFJ2wjAkAhqDSuOEeh6GEdYhXReeo7Pdn8d/ToQxyB/oPQzBlVYgwVnynx1gOs6E23xMrgg2a9
	vRL9mSrpjOlLEFoxvvAuS4UdnJ7k=
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr31075697eec.4.1796020873953;
        Sun, 29 Nov 2026 22:41:13 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm84193898eec.19.2026.11.29.22.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:41:13 -0800 (PST)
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
	willemb@google.com
Subject: Re: [PATCH net-next v4 11/12] selftests: net: add amt_v6.sh for an IPv6 outer transport
Date: Mon, 30 Nov 2026 06:41:09 +0000
Message-ID: <20261130064111.1858582-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179601051449.3146.7267005649784031183@kernel.org>
References: <20261129034652.1853485-12-omar@blockcast.net> <179601051449.3146.7267005649784031183@kernel.org>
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

On Mon, 30 Nov 2026 03:48:34 +0000, netdev-bot+sashiko@kernel.org wrote:
> What happens if tcpdump is still running but has not printed
> "listening on" after all 50 tries?

The loop ended and the sends went ahead, so the ff02::1 check could
pass with no capture behind it. v5 kills the capture and returns 2, the
harness-failure status, when "listening on" is still missing after the
loop, and test_mcast_discovery() accepts only 1 for the no-reply case.

> Is the "amtr is NOARP" part of this comment accurate?

No. ether_setup() runs last in amt_link_setup() and sets dev->flags to
IFF_BROADCAST | IFF_MULTICAST, so amtr goes through DAD. v5 drops the
parenthesis; $RELAY stays in the accept_dad loop.

> Can the inherited ERR trap fire inside this slowwait?

I checked on bash 5.2.21 with set -E and an ERR trap: three failing
`test -S` calls inside loopy_wait()'s `if out=$("$@")` did not run the
trap for the polled command, and nothing was printed. I have not tried
the bash versions CI uses. No change.

-- 
Omar
