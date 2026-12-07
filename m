Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679417;
	b=JRnIpjIN9uiXrCC2r8kthhWy+g/MyudpQYOjOpl6JLMHEcPw0wQ/Jwtyd1PwZEGtUR3+
	 jQoOLEMRwtQXjYHId5ib+Tlk0xSR1MlPLmQ4CvCzvMLX/R5aDG/zT8ADJ9OBbYEsgmdlY
	 zfk8otSKQ4D3qf3q26Ss8sCNBZvPpS8AzgDwHfeVMQ9c8gZ0OSaC0O9PWYx5CNLrg7Wzf
	 vT0q9c2BPbwXJiqoci2sarjiFjDOyPbmKVQ3h6q7CnQpf6pk147Ui4YF6RkGnx7tUuEma
	 yBiwgzmytW79nJgOMW+fpCLJbRTmMZ7UR+umNgXEE4RW9e9dP0hWuA6Lsrx+xBC6NqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2v/7wAEIt5sQCanKIwPlBh9Ni+LCwyHZDKVB2RCzvvk=;
	b=dY/XX3c2houBYen8jQ6LwmA15F3V4shDojSlls9kfYxvJ9NKrdTxhi8U+mgg0sWhLOen
	 nzA9ClXTwrsKo9ESMAof4H5H9kIV1IKvOw887ruB/enhwzuZ3nPfSrnfUBdki9eY49Dkx
	 gs9Vrfom2sw6Dbd2xvwfGpbFrAUCTrfs4zhFOBsGgaknwrzECkaw2HNk++6zzzJ+zVmzN
	 gd8YNxjxccJ7zKcNu1G8nIqrscFoyNpbJruILvchRj1wJQZWc2F+5FGjkkf30ZdFWcdGX
	 u20acS293U6oFTm2CNLnoHq9tilniDC/ruWWYqclz2ixQMYysIX1q4n0qemYSPPnaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTVLbbwn;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEB6606A32D
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 21:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEB6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTVLbbwn
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso2499395e9.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 13:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679415; x=1797284215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2v/7wAEIt5sQCanKIwPlBh9Ni+LCwyHZDKVB2RCzvvk=;
        b=OTVLbbwnztCLoXIWa9fzQcWjjRtaJ6TB+HNJvf49xmkWAZxV8WbxTfAX4WJUAe1QQV
         24wI/fQ/poakuZOFUsKal8y6z5MUNkshu9P0sDiDLeajMl5vc2y4TQp+TmrBGdM5zkp3
         gLjZgGmJyRbRu9U7ll4PxbE0sd+WsTWROyAsga7gXnZPQvb9gALBXdXJMwt2KNXX2sio
         SJXJwHucFvU0lCoWr8xV1bVVV68nqzQBLckaSE2m4LQ2B0XEq1toeO2oEAo5J3NI4Xkd
         TxJedFmuIPtsc6vtpTvvScOeF7JH49lA1LeNaCl6etb53gE0dR9QXqwI95TWxeakNo8s
         UYhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679415; x=1797284215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2v/7wAEIt5sQCanKIwPlBh9Ni+LCwyHZDKVB2RCzvvk=;
        b=z3WS134D+1IW7Yd2r2koHVWjkDM3UHGbsOxMXh3hnalGS3pHGiHy5BpVH8+heIWbyr
         0rl/XMJsSJLuadVICL7l6TuV99OmaJNgDf8RwLqeSXamkfRaQ8aKne3cYOkva3xi2E/O
         RpYLDAsZLya37slEsF+H8gNDkhqgQVh34M+IL/sMenS0FBBuvC/eHU+lovXblWWC6IE4
         GC4089mYBAPoptzcjXfqcRKqsGmuOWyAAhANuo77/MZvGgZ6K+q3tYqihPEXZgJHtVVT
         piDqdbEWIGUrD4HeIlih6sAMdIeVwivOqV4C/4VtTfC642QqgWT8ykRNG7/f4zczpaYX
         1tKw==
X-Forwarded-Encrypted: i=1; AL+hErE6KeVrHBfL2rITQzEaOCfQv8rKFErqhGWamAAlp4n8eIXUcIFFrxQzkQuRILSmvaxlNrECfzX3LaVqRid2z88=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/lwsfwNeVgQzx+XYrlzsl+6r/06BsS+J38A9H4shqTKg1I8m5
	ZHfFAtC0zhfB35oJW2vel5Rc4blHq3cAN7RyAc3K+Q8Iwmh0oIo5gzwZ
X-Gm-Gg: AZFdTZdyN3PGoviedoEYXy0HI1z2aabrhpRZddxK2J2Glm0uakfmQ8E5/suwVIdWwYC
	E7hcKx2mABmnMc8zCtfGzBdIeSWOM9StS/pX7CblJFs4SNi3bRM8m5LEuFwpv4yWejzaavpDXZ4
	Qw8LYvXHN0LQC5rUxGELDCK0IDBvBjMqA6uAEuALb+tFyo56u95L7KaoT9dQ310TbUBAd4qLDiQ
	F+otU7K8DJXJI+xlggaCA4aagFytPEurl/HV76tiZxZELdUcip5r8IUv+dL/YPST+B2UtALVYCk
	QM3Hrc/7watN+FmgN2uSeEwI6u2K4JA3qD637W+X2bCkvDqfTGK9SIMuOrBCD3DYyg8Ao08Ybpi
	r2fCpABHnMVeCYyVnUqrwuKZO/3KVd/ImSDV71r5Sd+RS2QySgDpQPSZpNwyH06w1SLw8t5h1sB
	BU9XFrXsSdZ7H4XdwKpCS6ayPeguZqjeecbgxrKL6msPBLMuQ+Hrym1cZ0FS6UDnv07vCOC2a2V
	/0F1/G+HAX95cl00pNc2H2smu56A+kktQYMa3fweKpiDWfGqzgOPxkeg7hXSvK3+28w9sYeTMxk
	ZFjftZCtAZa3VgPJw8AkNK7AZDAAcTRWSqT97Z8Q2nlCU1PvRzPMFGikxS1sxrgT+Z9LYo+cMMF
	znL+TRmigTtRsczvX9O86XX+1B0lVn+3erNlXWsz8BEwzEobthUocHZRMv133
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr194305395e9.1.1796679414391;
        Mon, 07 Dec 2026 13:36:54 -0800 (PST)
Received: from L-022584.energy.envision.com (dynamic-077-012-155-244.77.12.pool.telefonica.de. [77.12.155.244])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06b4de3asm17951305e9.0.2026.12.07.13.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:36:53 -0800 (PST)
From: Xin Xie <xiexinet@gmail.com>
To: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	shuah@kernel.org,
	kees@kernel.org,
	petr.wozniak@gmail.com,
	qingfang.deng@linux.dev,
	fmaurer@redhat.com,
	luka.gejak@linux.dev,
	bigeasy@linutronix.de,
	xiaoliang.yang_1@nxp.com,
	skhawaja@google.com,
	liuhangbin@gmail.com,
	stable@vger.kernel.org,
	sdf.kernel@gmail.com,
	xiexinet@gmail.com,
	lukma@denx.de,
	fmancera@suse.de,
	danishanwar@ti.com
Subject: [PATCH net v11 0/3] net: hsr: fix super-packet forwarding
Date: Mon,  7 Dec 2026 22:36:48 +0100
Message-ID: <20261207213652.1989-1-xiexinet@gmail.com>
X-Mailer: git-send-email 2.47.3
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

HSR and PRP tag, number and de-duplicate each frame on the wire. GRO
and GSO can hand them one skb holding several frames, which the lower
device then drops or which goes out with a single tag or RCT and
sequence number.

Patch 1 segments GSO skbs before per-frame processing, outside
seqnr_lock. They come from GRO on a port, or from a container attached
to a PRP RedBox interlink through veth:

  container/netns                  host PRP RedBox
  prp0-peer ---- veth ---- prp0-int (interlink RX)
                                  |
                           split GSO into frames
                                  |
                           sequence number + RCT
                              /          \
                           LAN A        LAN B

Some old Linux PRP senders put one RCT on a whole GSO skb; patch 1
drops such aggregates when it can detect them. With GRO_HW off on
virtio-net, the host may segment them first and the RCT arrives as
payload; upgrade the sender or disable GSO and TSO on its master.

Patch 2 adds the recursion check Paolo suggested [1]. Master TX,
interlink input and the supervision senders hand frames to the ports
with seqnr_lock held, so a port that leads back into an HSR/PRP device
in the same call chain takes a seqnr_lock under it. syzbot's bridge
topology gives a lockdep report; a tc redirect from a port to its own
master deadlocks. The locked section is now marked, and a frame that
reaches it again is dropped and counted. Unlike the sketch, the mark
is kept in struct netdev_xmit (per task on PREEMPT_RT), set with BH
off, and the report is a rate-limited message.

The mark is shared by all HSR/PRP devices: inside a locked section, any
frame that reaches an HSR/PRP master transmit or interlink input in
the same call chain is dropped, also an unrelated one dequeued from a
master's qdisc. Passing them needs seqnr_lock released before the port
transmit, which is left to net-next [2].

Patch 3 adds selftests.

Tested on a lockdep kernel: the new and existing hsr selftests pass,
and the syzbot reproducer no longer reports recursive locking.
PREEMPT_RT is compile-tested only; GSO skbs with unreadable fragments
are untested. No new W=1 warnings.

No stable backport is requested.

Based on net 6902a2bb708c; also applies to net-next. Patches 1 and 2
conflict with Sebastian's pending net-next series [3]; their notes give
the resolution.

Changes since v10:
- Dropped the GRO patch (v10 patch 1), as Paolo asked [4], with its
  tests.
- The port type refusal (v10 patch 2) is replaced by the recursion
  check [1], which also fixes the redirect deadlock from the AI review
  of v10 [5]. Unlike announced in that thread, the refusal is gone:
  the check covers the syzbot report alone.
- Patch 1 (was 3): GSO skbs with unreadable fragments (for example
  device memory) are left whole, as before this series; dropping them
  broke their local delivery. Reviewed-by dropped with the code change.
- Patch 3 (was 4): GRO policy and port refusal cases removed, cases
  for GRO on the interlink port and the redirect added. Single-producer
  cases now send from one CPU (raised in [5]). Reviewed-by dropped.

[1] https://lore.kernel.org/netdev/923664db-2b04-4440-8b07-2965c1e97aa0@redhat.com/
[2] https://lore.kernel.org/netdev/20260805-hsr_deadlock-v1-1-d8a6f06fc5a8@kylinos.cn/
[3] https://lore.kernel.org/netdev/20261203-hsr_ptp-v14-0-1511ffd4c362@linutronix.de/
[4] https://lore.kernel.org/netdev/6aae7800-5306-4839-a4c8-56265a0fae45@redhat.com/
[5] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261117141922.20-1-xiexinet@gmail.com

v10: https://lore.kernel.org/netdev/20261117141922.20-1-xiexinet@gmail.com/
v9: https://lore.kernel.org/netdev/20261112153333.20-1-xiexinet@gmail.com/
v8: https://lore.kernel.org/netdev/20261107220544.20-1-xiexinet@gmail.com/
v7: https://lore.kernel.org/netdev/20261009201324.17-1-xiexinet@gmail.com/
v6: https://lore.kernel.org/netdev/20260809121455.1745-1-xiexinet@gmail.com/
v5: https://lore.kernel.org/netdev/20260807140751.1351-1-xiexinet@gmail.com/
v4: https://lore.kernel.org/netdev/20260803222211.877-1-xiexinet@gmail.com/
v3: https://lore.kernel.org/netdev/20260731090224.18-1-xiexinet@gmail.com/
v2: https://lore.kernel.org/netdev/20260724161253.79-1-xiexinet@gmail.com/
v1: https://lore.kernel.org/netdev/20260722171836.196-1-xiexinet@gmail.com/

Xin Xie (3):
  net: hsr: segment GSO before per-frame forwarding
  net: hsr: detect transmit recursion
  selftests: net: hsr: verify segmentation and ordered forwarding

 include/linux/netdevice_xmit.h                |    3 +
 net/hsr/hsr_device.c                          |   24 +-
 net/hsr/hsr_forward.c                         |  215 +++
 net/hsr/hsr_forward.h                         |    4 +
 net/hsr/hsr_slave.c                           |   12 +-
 tools/testing/selftests/net/hsr/Makefile      |    7 +-
 tools/testing/selftests/net/hsr/config        |    6 +
 .../selftests/net/hsr/hsr_gro_superpacket.py  | 1199 +++++++++++++++++
 .../selftests/net/hsr/hsr_gro_superpacket.sh  |    9 +
 .../net/hsr/hsr_ordered_forwarding.sh         |    9 +
 10 files changed, 1469 insertions(+), 19 deletions(-)
 create mode 100755 tools/testing/selftests/net/hsr/hsr_gro_superpacket.py
 create mode 100755 tools/testing/selftests/net/hsr/hsr_gro_superpacket.sh
 create mode 100755 tools/testing/selftests/net/hsr/hsr_ordered_forwarding.sh


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

