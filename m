Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283322;
	b=AxahrM6hl4Vd5FZsSZH1FLeYeB2rv2lHZUa0hImIkgYr20O1C8mgt5OG2fVEG66AzSIN
	 PVXsWvBVR8jHfswZhGhdukoH6DXdvPFORYlBzikrIU4cazcx9F/eoT+OpqwtkS2pwu+CV
	 vN5aL9Pg1eOu57Ao9bKxXkne6HMUyiV3RUW1Gg0wPQ97U8HOims1t2itld3eWaaeDohZj
	 fT5Vod57yfCRl9tIWxKA8YZpUyeaTX4Eq3VOccLliuXyW+mRpa3BFLvcrC0G/OY3h8xFp
	 fAhGqaIxeccSxsu+4aNGYiZDTffwJAKnV5SpthM9X3ha4A+YmkdszCMSB1+EuyZU2lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RW05N69/SMj2zydkluicoR3MvDBkdGIfSMbXWoyBI1Y=;
	b=m/+cxRWXmdLOVj/n06ptfzDK1o+HAZKLTqboDHNlfvel+TKVRVudriugSlkLf2vy78Sj
	 JY5zth9n4mIk9zlYtzx4sg/+nK/TPkEhfAt6pL0ylO7HBvaLhez2jH8FeIgUCIvdqq/Fe
	 dtgQYK+1ofAI+LCmE5LZ2NHTMNEoHqDXwSO48LQsYwfHpD5rfB/IPjXSN16o7QS/C8e+H
	 c/K/HXnab9uZPbbdZLV4uxhY9vJxm+CQigdpqGQFBD9CukEEh7O1EBXmk1U1NbQ6Nk5Xd
	 4z9KieTI6zUZBVx/MZSHeXAQd7373xzRPgtQiT/f3KATRHiec8yAxApNMlYqVFiQ0Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="g/C4I0Ls";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE3F606A324
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 21:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE3F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=g/C4I0Ls
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2294156eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 13:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283321; x=1797888121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW05N69/SMj2zydkluicoR3MvDBkdGIfSMbXWoyBI1Y=;
        b=g/C4I0LsXAt6NP8QYSkOogA+XIhFkb9nDCs8jxsAeJagFmaren7Fcdkq5fl9AicGqM
         rrtfvXSyPV6OIRbKQBOVCdK5e5foX1qgdazDDOq1K3QM5SY6j4V8mGDLO1n2Jc64K2Pa
         +XBbS3Z21SJdi/AOrU6K3ZO1n3mHf0nXl92Lu3M5X8qCf+LcvEoHrwbwRXmi8tLC9rlo
         mFlsVZTRfkdenvz+ZxcCUXhgoXVyxGqm7N39jPt2o9T4zMQqWpsEc89iaQHl5B5O+xD6
         QvBlW/0SXJLI0esoePEPlNnqiKcCHtmmY23M3NHeol+Uwcqf3GDMTSVlcT4O7mhoXakO
         3ivw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283321; x=1797888121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RW05N69/SMj2zydkluicoR3MvDBkdGIfSMbXWoyBI1Y=;
        b=aj+47Y81c2pV1WFxTHzTi/q2OT5oh+zl2ytNo+8tNaB81newae4z914KyhxzSKT2Xp
         O7Eqast9LyskE5fRzA8Qg1NFExToIMYEebwRKu6b0O8yqw/3epKE0E/10Ap9W4Rb9BoQ
         Z08Is7F/S1I79ZXdQDFp5UNbTAyleOGk8EQ9u+ymdCp3W82S85eZ7MzNN44CG0HFfyHM
         EExIEnVWcpuyjewnN+Qi61d5URZoJldlQwrLUZQgO2YFCcqjr7GgOz5CbOO4MKgBwVHI
         ujgVco1lSlev62jXaNMbiR6ehYgb/SnRb7yAmUdjsgqhEJihHReD4y03Ei/XNvjlmO9b
         SCgA==
X-Forwarded-Encrypted: i=1; AL+hErECm79BEVk27JXUJKBE5CxJvs73C1IIdh5plSpluwU9KtXnw04mteHRfU152AyAfQs4IN7xNC4/UZCmWVyecFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6mFJ68JOZo1nHyoToY+4MTOvqM5LzlXNYr9x6UYsLl1iIClR4
	OMsBZ7zsZT1Nhpyd0lnP3btjE1qPl0F74l9jImAQhKLJLHx9MkYS9jPvSrt/sv3wh7Y=
X-Gm-Gg: AZFdTZdAbG5sDGrUoYIfzPqGRmzWqg2fl00CmY1Z+vaFi1exrFWymnB9cyTWTCQGO+r
	aJDGHBrJ9GPLZd/GbZWGc4/JKf9+12Eprng4meIrebp3DC/R94ZFLgfDLPLF4euya1+0SX2pYAU
	/TuxWgskQWfSHe1A6Oxg36aq3lcw1lxez1dHSyvApxVZ93kYZYCZGU67A+nqysPirC8zk7Y0fWI
	ny00f4MJ+bcE4BwtkpQAPZFGADlvoHHx3Fp8iUlMWFsK/Zia4hma3MTJBYc8nWIoRYAh2EHrR+p
	ykOD7AXMf1rn1l3PSEzaHOxd47sFyQXVBbjSppoz8WFLVJtxgLrxsHj1QF7wCvlFg5mtrJnINbB
	E7rd6A67+sHC+AFL2XWTLafOMsJseQOQsYYPVX9VMpgppCoe6Sv9zwJaDBWRDsfB54yI/5GnP3/
	ondYph1n93Wo0oew03C/f3V60Y7Lo/6hqhKh4wTRY8FkNWcWdYZe1rkPCn0pFKk0igwZS0bpv74
	/46ao4LKosnuHsa6preNe2RHi4sMolZOw8VVRXO+2mrTAN9H/fC1xT+4rAjxMjJ4R4DKv9hCqox
	zSMjF/sn+iKlVXYiRbPDHLwZWu/GyxLVGvjOOKmASRcvWhDoYXNZZEM0NXeSBKeUZks0OCXzCYO
	8LGGjhKfFmzhuQHqdBopO/hd+Uvo=
X-Received: by 2002:a05:7300:80c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-389f6411f3dmr10361393eec.21.1797283320978;
        Mon, 14 Dec 2026 13:22:00 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm30871756eec.17.2026.12.14.13.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:22:00 -0800 (PST)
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
Subject: Re: [PATCH net-next v6 05/12] amt: forward multicast data over IPv6
Date: Mon, 14 Dec 2026 21:21:57 +0000
Message-ID: <20261214212158.1960711-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179627239875.3146.7780779712413401386@kernel.org>
References: <20261202043200.286260-6-omar@blockcast.net> <179627239875.3146.7780779712413401386@kernel.org>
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

On Thu, 03 Dec 2026 04:33:18 +0000, netdev-bot+sashiko@kernel.org wrote:

The DF=0 case is a real gap against s5.3.3.6.2.1: the relay should
fragment the IPv4 datagram first, and v6 did not. Over an IPv4 outer
transport such a datagram arrived in outer fragments; an IPv6 one has no
outer fragmentation, so it was dropped. The v6 message wrongly compared
the two.

v7 will fix it. An IPv4 payload above the tunnel MTU with DF clear will
be fragmented to the tunnel MTU before it is encapsulated, on each
tunnel's own copy (the MTU differs per tunnel), and every fragment is one
Multicast Data message. A packet with DF set, IP options or GSO is still
dropped. amt_v6.sh will test both DF cases.
