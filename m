Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980758;
	b=ic0P1Z+NmVbJ24m160RF/KQVs/Zl4FJLE+BAd3/ByL0lfW5gzwIqYChbvNZfHmP6SFZU
	 nXaeeypsg+GjeAp2Vuq/HPkO1wxSJhChH3/2SALEtxbMk0Uqf/MykWXF7lU57LLCxS/v4
	 nakNBrjWd6CppoIw+OS30FC9Co5qvQX2x9/mjChzeQbPOIP77p+IOUFcIbdfr60fLxuUs
	 5B2mbZu9WtTG3rDMTN6hzqCCNkStKuvAkOhJQqO+ahExuw9nis9yH1n8FvMCpUH2Gl9OT
	 Gee2rKt1xYTllUPf9XQDnoL4b1g7v+C3TYLFG14eIzMrndOyPH+mDm2UoqSSqwKwoDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FkrmiBS3+MpwAy0n77s6HzvhR1pR6PkShEOO99K6iv0=;
	b=FAKGUZOhxs2bJ6nOekNV3SoGv/LovcaWdZa4gfUvtwRQ9paDzGqnR2npzs5EEhYDE0Za
	 gLBa/BSXhmLivnInnPT7k8QGHc0KboULBIfE3CXADLZH1wpaGzsdzrA6ism3h9aDk/xFq
	 wilFA0xQ7wyO+UJ0gwd6/6eWRWElJJtTVWlNDCushWbO+S7YFSwAWg8/z+pD93CzcRdTr
	 gKXu6lMLyy3p9PCd3NNe9z2uknUJZPy7Gk3N+LXgoxGyqfTWVJu3VFXQS5Wb/vZDjdq+K
	 ejdHH3gCy/Clg/Tr1IV0ioOetn/Q+YtxljJ2hqeKQEyzy572Gzuw6+ekNWnVbUGfseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ft3mje6O;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE1F606A32F
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 09:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE1F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ft3mje6O
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55ceef2408so107792466b.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980756; x=1797585556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FkrmiBS3+MpwAy0n77s6HzvhR1pR6PkShEOO99K6iv0=;
        b=Ft3mje6OqOXwOUOQj7Zl6f3EHDmD1/HGawdHuUUiMK5ub8vKiFefVW+RRuVr9yylL9
         aEAJnYkvdQ/JudJvkAOGb9HEO7TIJhXg0ocZ26XxWQuJBRDy11mXVFW8N52Lvf9jhrmS
         umG8Nz97fWXC8+4to0Mjak5m5LhFjtv9n0Ozf8fJggou/yvNjQUod48Qvvdvkpz22BqN
         O5KOL01J3su9TbK5K0AFGMiEVNq9n6BmLYrnDOGCKVjmbQioc+IYOg9Dx+cZI6rUkB8v
         +Nc9O0m/DRaWldN9Z3e9T8ojfaw1FCoSarDfi+BgljzAtX9Uxa138Dr5HtDrlEPFcjxS
         0TSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980756; x=1797585556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkrmiBS3+MpwAy0n77s6HzvhR1pR6PkShEOO99K6iv0=;
        b=AntiY7L7Wg3pMIlMuzUCFCIfpX+g8Ge3pBxWPKA+Ez2JbFMfs8sOWB117R3llxsYot
         5+PyZZZtyPip9vH7kPPdOcToSaAghIGAONSSzDnH53hsJNWekGBQK/goVXMvP3P7lLKU
         R06WKWUBF26krjY34O3Pt3Ez+yuuCi2F22IUiskt2t11L+QwnaZ3MEeoRNe1+7WsZqGR
         uVRCzh3lKyt+d4Rw2MQwcxW+4XDtiZPFdwW0j/rxrOHrZlpTNGSGe5CQXg3bcmLs5pHT
         fFXAr2TpyQo7tyr658mvocIC7Bk8tPUGstHlmLs39yCp+B0M0MkW98ek2blOgI/3uj47
         mtWw==
X-Forwarded-Encrypted: i=1; AL+hErGKKzQ55jsibVuwxNmkh+adG7F++6hVRbLN/6lM92aXIUohaZcKCVR9WZ+o8gfybbGh2LP/oANbKX2Siz75RFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeQ3+kObD+uhubbWv80zxF1yxGvq/9Qw7BLl7P7WP/qGgcmTZC
	BYLxQgkqdxe0pPTysYsMCp1Vu8ndmpOWIlNHKLAFrH7wZ0rPyCXHGveT
X-Gm-Gg: AZFdTZe4ZSoHifzCxODqzwtCWLqF8LVcnGh9CWLvI48v+EjwI1qoqEqzPAsAYfEqJlR
	nIjrmC20yXHH0G94+HDIMOm9eo0NRCLnL7TmVUyEHbIR7Mrd0Z3bZqqJwuL/XaMqzPnSRKKfFta
	1Fp9HB8BiI92hlVioTVSHnYhGzhTWeR5FNbrI/d/+DrX8f7QkWUGyZ3AsiqmvsipdJTXUh9gPet
	5gqGtWOuEwix3KEF1DC6iRWR4g6pCr10h7akC2MegkeqR5WKMjRVS1I7QjIpb5XmEPYhdBrfsZG
	NIuj0P3uxO+4oFBt3k6eLKIN/E72/1t6OfORs2oaGOVpn65xFk0azvPaJJXEN1y9iAOzXPyHXB6
	rne9h6C4cf2qx9hy0TL/wGfYRL5c8tjs9LuvFeGqRqZMfy5At8/U88OFCX+uNFD/xEu2Fkjci3f
	hF0/PvIAtW+mTpcXiiUQoMzx0FWJX24Dc1Zacurzr/eT2a8RHjgENyBaZbA62/SFW/VjzPYQuuh
	gTErm2CJLCJCDLYCXB7YHhDe8FGHNwIsqz6pwr/XnafbGx07GvREmQPZihvjECAowBsNJoN3c9y
	TBsgZpSwNfY+wvgP3G8+e2kfjfQMoXP4f2aXf6IqnnRvONoI
X-Received: by 2002:a17:907:9611:b0:c50:5cd7:2901 with SMTP id a640c23a62f3a-c55d114ce3bmr146882966b.23.1796980755750;
        Fri, 11 Dec 2026 01:19:15 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:15 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 0/3] wireguard: two fixes for peer removal, and a selftest
Date: Fri, 11 Dec 2026 11:19:11 +0200
Message-ID: <20261211091914.20358-1-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Removing a peer while its receive queue is busy can leave packets on
the per-peer receive queue. Each of them holds a keypair and a peer
reference, so the peer and the keypair are never freed, their key
material is never zeroed, and the peer stays in index_hashtable. Patch 1
frees what is left.

Patch 2 closes a window that the Sashiko review of v3 pointed out: the
peer's transmit_packet_work can still be running when
peer_remove_after_dead() drops its reference, and the worker reads the
peer after its own last put. I have not reproduced this one.

Patch 3 adds the test Jason asked for in the v1 thread to netns.sh. It
covers patch 1 only.

Tested on mainline b3b75d4f18c4 (7.4-rc6+) with the WireGuard selftest
VM (x86_64 KVM):

  all three, 4 vCPUs:                       pass
  all three, NR_CPUS=1:                     pass
  all three, NR_CPUS=1, 200 removals:       pass, nothing leaked
  all three, NR_CPUS=1, DEBUG_KERNEL=yes:   pass
  all three, 4 vCPUs, DEBUG_KERNEL=yes:     pass
  patch 3 only, NR_CPUS=1:                  fail, 4 peers and 4 keypairs
                                            "merely created"

The DEBUG_KERNEL runs (KASAN, kmemleak, lockdep) reported nothing, but
the flood is slow there and few packets are queued at the removals, so
they say little about the leak itself. No run exercises the window
patch 2 closes.

Changes in v4:
- Patch 1: the comment and the commit message no longer claim that
  tx_queue entries keep the peer alive, which was wrong. The commit
  message mentions the key material and the index_hashtable entry that
  a leaked peer leaves behind. It also corrects how the bug was found:
  by an LLM review of the removal path, then checked by hand and on the
  router, not first hit on the router as v3 and my reply to the v2
  thread said.
- Patch 2: new, flush transmit_packet_work before the final put.
- Patch 3: the comment above the loop says that the leak is only caught
  reliably with NR_CPUS=1.
- Rebased on mainline b3b75d4f18c4.

v3: https://lore.kernel.org/netdev/20261127102243.49405-1-apasichnik9@gmail.com/
v2: https://lore.kernel.org/netdev/20261126094722.73025-1-apasichnik9@gmail.com/
v1: https://lore.kernel.org/netdev/20261003201625.4572-1-apasichnik9@gmail.com/

Andrii Pasichnyk (3):
  wireguard: peer: free packets left on the receive queue on removal
  wireguard: peer: wait for transmit_packet_work on removal
  wireguard: selftests: remove a peer under load

 drivers/net/wireguard/peer.c                  | 31 +++++++++++++++++--
 tools/testing/selftests/wireguard/netns.sh    | 16 ++++++++++
 .../selftests/wireguard/qemu/kernel.config    |  2 +-
 3 files changed, 46 insertions(+), 3 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.43.0

