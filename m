Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089047;
	b=udKlM9z8qOW4VtC71GRMUvU2Y1j4pzSGarwgSaKx8Qo9CGYX84KTpMFGRKVFaOjz+qyP
	 tLodWvUXYNbTFP+eHpZuAmqsdsuVwu8OQvjtQSy7p4BW8pL43NioB5yKpaN9h8mDQRk7X
	 fwnYvQhp/KOTbjdXE1kpIUu/W74ZyB/iXPOwzp/LYOPsTapw7Tn7ar+2oOba4J10H7EDN
	 8G6LJVrRN04dLlENyzVNvHEWrmbIzY3MZVlYCLhR3UNTVIUWW80DNYTcKEhuU04oHVpFd
	 A6RQdPurWoa2fUjD9Sj5yhcepFdAtWxIgbP+T/YElLTzVU7tdrLnOS5wRuc03AlJxsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
	b=hpFFU1g44eD1KLtfiI3ytkFhgXH/kmIViTC5fRJBSWey47WndhidfDRqD12t7symx7Ki
	 dAsSVt0o3WPT0aTd7YqVjyxggVSZa1gzHAt7nQhjaJ5h6iYm/tyG0dlFijHA/izNle0gL
	 i5QBbm6KnIV0jpaUUUmH90qkX7wf7xd+hYtAJLAtpgqWHazUe1T9AJ9LHXepxHI+dD4KA
	 HccWMN3Tt+Qpo7h+rPIMqzSSJzerLxS7WZLq57VwDcuuOfyEJ+oCUI8yWmpYRl82/ZBJc
	 EqFTzWKw5OFeJII/+5po7BffJze62lMiS2msqnqX16cV/5mrR52bRvS1pRnUDEfubGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="WB/k10Mj";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0647606A32D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 15:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0647606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WB/k10Mj
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2694156a12.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 07:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797089045; x=1797693845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
        b=WB/k10Mjd2WSiHcbtM0KESDjzWoxgdiFVhRoBfJw77Uk17E/vM7caHYnZeYfp8dZVP
         LTUyyrtaybmaMBdT9as+i7POpoYrdepKTXvJwknLsVJM1iloAVeL/OF1RVtv6JDCZb3K
         S+PeteMAAUjB31MNroVMiTt6NZBMupSp2WugIN+h+70S2d8Gybo4r3TYjyYrmasuowyt
         jg7unrfl7K7VX3Hlr2IAnRL4bZT/OMrlldSfd2vswxZcAzfMnlcVsZZvynEKt8GMLoNu
         g3asETc2BoF0r+tGkwebqelTG7lMptUELn+JejGWrmKr/ktPxKgL6NrhyoEnZnGhUZP+
         3Jsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089045; x=1797693845;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
        b=uxSqFkMtDCJeh5hYWciON6GBNAuoG59gSmQSwk9wGLNfcrpvr1gHKu0UVzbhJLXMX0
         VlPYEGD3Jqrptn/AInd5lhJ3vHtj/0/eqTS0ShMs/re1ngqTjR2AmWTDUpU9X6f/xUEF
         DbSm+aPAeicwoBX+qJ0a864meTF9kLgPuoR1CdVbgZwUvTZRTHXmWB5FgPFQWJNaEBui
         IYqenoXkx5F4Qrt3JWRsD4G74pZZ7mooUINr2K/T5QQa9yjBzUbtd2ml49gkspbMC8h5
         0Kyjx54utRuVSkC4BGOh7k4O70U02puc+zu6nSYGrRzn88J+yzvudgeZorxmLaud7I12
         AO8A==
X-Forwarded-Encrypted: i=1; AL+hErEpo5Wm8pGZY+5lQRhFyMpFg7WN9g5E86RofzawFnfoFFRB1WB1G8RKLjIu0bZDfZ1G5TFmF+53I378k/hRodU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMMAvxAr32NMttLB3Wa0RYJEV6FIuT/9a1nUngTRpmlMK95L39
	A1nY5TPlJFKSXOclKUKMkPe0aqKQPEJeuudsMz0gSak1vk51MgK/MO9rh4irjsAoGQ==
X-Gm-Gg: AZFdTZdxJhuTwOn+mmQswf30EyyC8B9hhDqq8dJK/W/FN6+vtAiKdmIaOJO47/mS5Jk
	Hz93h61rzQGRragQG2ULtqep4hSVb7oKeseVlQH6zqr2rtINKTnrfmYGz91+Fa2eLR2IHMefWdz
	DouGuQczlBgevftyXpuFRfrJKK+r0vbWXqy+JeorxsPd29KtBmHXF2Hlm/mtZy8/Z8MIyM4pZyF
	h4jp7P7IDf+OkQanqCgDiwquYOHBHB54Nge+U3XhJz9MkQ45UsVkkscHnihtzsIWHwSxuvGO4MM
	2m9j4v/4EQhRVhOqBeemej119+KnapAAaBv3dlyrb9AUkfUygIeP3BWjR8+TDD+1gfIbga/3muq
	/2hBxiGL5MYPsa9o64nSh+FdYRcV8qWLNDGXBU3qyBfo9GpREkFapIYJdOmx6syV8v7ymIr9piF
	CSyl14vj3ypU7fXQGphwYm2sV8s2lfOGlxipDbK5D4+qrCiUo65sro89Gm46/zbp1sH/fG5mZNo
	QH2vNm3D6EQaHGqoXmRZF8xn3DkonSRFFhSBGJYKq7BxQ+xMV0GyxagbtAwno0+n84JvvwkALyE
	x9/PDqF4eBCZbwgtHyXyn3+UgB5EEAHR+AM48fbIKpEDAgCZwwMxdtsUOc80LYDzKPLnJLk9b0V
	SXpUJsCVOgCuAbpN8P52BG22a6dePluxAvHwz2tKyAM4RPloxkd3dzdnzJc/yhQvRwmxuSCnYH/
	9NEVL7DZGmQtxraKdS8Cv04yDHl/4f4q/5KiPXX/BWnu4B7dRZZWeptp4W3MZMHGqDj/202RVtw
	MMtp0/2lWyXMo4Wv0nbiHCXB5QTmG4P3bJ0dqzjKVBdp2CPjy2+hxs3Mxvg5Yh/mjhJ6o/gRkc4
	sk58ZSBiNPLzDSeUDj8ICzBZXt3uSRuAz2+/k1WAjA==
X-Received: by 2002:a05:6938:e042:20b0:c55:5121:cc31 with SMTP id a640c23a62f3a-c55e96a5087mr117782866b.13.1797089044959;
        Sat, 12 Dec 2026 07:24:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a69sm199273766b.6.2026.12.12.07.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:24:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	qingfang.deng@linux.dev,
	gnault@redhat.com,
	bigeasy@linutronix.de,
	26031212468@stu.xidian.edu.cn,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/3] ppp: transmit data frames without the unit and channel locks
Date: Sat, 12 Dec 2026 16:24:03 +0100
Message-ID: <20261212152403.1186542-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179605359638.3146.9210576638379871377@kernel.org>
References: <20261129144319.1489366-2-julius@bairaktaris.de> <179605359638.3146.9210576638379871377@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 15:46:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can ppp_xmit_lockless() see a channel that ppp_unregister_channel()
> has already torn down?

Yes, while PPPIOCDISCONN or PPPIOCCONNECT races the unregister. That
window is the one the cover letter names, and "ppp: serialize channel
operations with unregister" closes it:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

There the unregister holds chan_sem, which both ioctls take, across
its disconnect and the clear of pch->chan.

In a KASAN guest with a delay added in ppp_disconnect_channel() after
pch->ppp is cleared, closing the PPPoE socket during PPPIOCDISCONN under
UDP load oopses on chan->lockless_xmit without that patch, and five
rounds run without a report with it.

> The locked path survives both, because ppp_push() checks pch->chan for
> NULL under downl and drops the frame.

It does not on net-next: ppp_push() takes downl and dereferences
pch->chan without a NULL check, which is the crash that patch fixes for
the locked path.

Julius
