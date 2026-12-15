Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378100;
	b=YxLXcTOOEfeSxHpwWzTkHyozVgyH0g7uLTor4dJWOBN4m18U8Ff3rXIBYEhtdrzpvk+0
	 TZ2eck/RBscw46RHqddUcob9jsOD9tp6jQmOwcuPnnwzyQRcka13W59iDCiVLRaMI11fJ
	 h0ezvS5DyGAG+DAhSHZ3EFEuqPkj1ltSt8SFS/diAuVkkGQG3yR27+8ENQlCG4mFxweEt
	 Ukik7o3ySXioAVjbk4as+HRBBwkuYx+PHsyQJrDKYjO8HQHJSKPBGhvnBE+WmTUGYRKHL
	 r3JoMn7i6Fn3/e6S4QjeUqvXlPTBVtyedyknDySW7nm9B03V27owT9t/EHbbZh+ZrDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PjTXAp7obHCeuFeLORlTglxOX8Z2ij59pLfLUO8ip1Y=;
	b=E/yO4knd/kFTWOBE3Vr1anzcJP0+ubYZkMDNcO6LYU7fgpoN0ksFo3KfasFWPLU19ruC
	 GFBx5K2nD48SIQfp1bvLa3PLVncIDubwKw+IwEMO5l+eeQYKgFoMmtwUQds5z51poRAYQ
	 26tHQcJkjH7AE2Jk5CpYPVDUhVnK7g6fz/nRmLdqXujIzXJ7Q/NQImuXIzqesZn4Vi3iv
	 CmQowmKxegWDqlRpK4WGIe+86fSzyWTRVyZV+ZWJwE2hABKRAPaV50ZxkoAMMdPW7rKT7
	 XZ8i5i4z4y1uuf54qTZfl1w/NTNz89JFn3beygNm2hEgeQA8TJYh3y/h4wWlTAqO/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PHG/tS2m";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67170606A332
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67170606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHG/tS2m
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9497a167a6aso191812685a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378098; x=1797982898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjTXAp7obHCeuFeLORlTglxOX8Z2ij59pLfLUO8ip1Y=;
        b=PHG/tS2mD+rLXH9VlbwiE6qdlizyquWRUEJQPAPcn9JA7WRrhkMUlaCj31YvhncGKn
         x5+3O5UCgESWfEq2KHwukA81jJwJjgysKpbNVzZMdHneW1zRyBSIyC1LAMsQPg73eyOi
         YpCO0FL1+V7Xm1iRRPAqT4ynq4xba1b+RI1lpel9dXC592CvXUnOKCN48mHwmfQfN6EF
         qYtMkYseuaLuWiaH3toAihneP5JwGOhdckz+J5GnoAs2CK6BRdOXVN+t0WY3hc0sEp3y
         So8EocjcAhOisjXhC6f9/0gNRR+/6/JQENJsZrZSeiP8V4c3gOGfU0iKob2EiVYaUZG/
         dEvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378098; x=1797982898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjTXAp7obHCeuFeLORlTglxOX8Z2ij59pLfLUO8ip1Y=;
        b=COONVzPcsVbtnN8Xp13L3vLIrBLk8ZSbWRo+R4RxWIbcnjxWycv2RR0GR+ng8YoaXe
         eWi+quhhXCUDbicE82q9hoXo2+w8iPiowooWm8evc6KsqTqlipgT3eaZzTRsM1wmEt2Y
         XiQWCe8/kibqHU5TFBEryEQbgdgY2T6OTXeagS9jY3KfIcwYKlYGjLlrenew48dOvrII
         U9nZ9LO/uYeLXn6Q/+CPLwxIjLC//Df6LdZsDWgo7stXFKQKwTUstYLLB0c9myV5RVVG
         aY2V24d7AZjjokX5dxRmKVZN3EpjSZSfrJk5D4E/z0h2oECMsZX1vgPMJy66zPzXRB/Z
         ICWQ==
X-Forwarded-Encrypted: i=1; AL+hErGasK2NKFEG7KUAkuOutYAt3vynUzqw0OS4/qRfes+4IAZnZ4hMLuSOgXtuEyrv8JRX3Px1bPsbC6SNkco3CoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEds8JYXDS04Ix1hnXKRMiZC135uHUYK3URua/HTKXTPeC73pKR
	epSX7fZM5e7ytQ2jksVKx4nzGAtDB0ADxrA4rkeMjnYxP0yu0XjnB4sR
X-Gm-Gg: AZFdTZdTQJ/4HESSoWPKkws4IY4nbffuu9mVmWl2ZUxnibs6sWxNT10jblxsiu9uuNa
	lrNSeqj7V4BeTMSjThBZDAjuR0H6u4nkUWd0G4Kd9l4pQl003Jmd5E5YAY7NNJe4rGqwjeKFQ1y
	UFJtKFuqQGfprDn70N2GrQ6NDnDmbrihkziUEH+MdBHvUSQgXNF/cz6AWE7WyBm4s9lI+buyEbK
	jdGbIkubkugb5RtpH7vNrmUXyhaA+69qnhycICyRn1KlX8LqRHSqWaEYxI523ZTARQ5jxq+2Ava
	6JTVGqTzx1ta7AwQBdlpdJQPtuFYuKk8c5iUYnJuB0BXxpPbaYaXV71Rbkx5mUD8RljamshmwB6
	te+g4tiFdoR/jp3gdXMIlQdJ8g4i0n+P+k6thq34CxN04Otmg+RZ4Rr5pa4bbPgYsULY2sUDvvp
	4aVGspau9Ri4pUD5l3xgkMaV3H7YV3+xsbVwgNHCaxxbhd/sfU98sizLUwQ4nBAawxQBTOnkNWY
	zt6UHiD4xlbBT86KveOl5LDk3Kz3B3+FAlXRhWRrytBOkalCkFWVivx3g+9GFLZDtggjMdHtUwA
	9v9dbzHsEBTX/6BQyH2MSFixFA==
X-Received: by 2002:a05:620a:17a6:b0:949:a6b9:25e7 with SMTP id af79cd13be357-94d8463fab3mr32729385a.38.1797378098354;
        Tue, 15 Dec 2026 15:41:38 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:2::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ec831efsm58450385a.33.2026.12.15.15.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:37 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	juanlu@fastmail.com,
	bobbyeshleman@meta.com,
	dw@davidwei.uk,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 00/11] selftests: drv-net: Test tc-flower police offload
Date: Tue, 15 Dec 2026 15:41:25 -0800
Message-ID: <20261215234136.574254-1-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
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

From: Mohsin Bashir <hmohsin@meta.com>

At Meta, we intend to use tc-flower ingress rate limiting to limit the
ingress rate of containers. Each container has its own IPv6 address,
and a tc-flower rule on that destination address with a police action
limits the traffic the NIC delivers to it. This series adds
tc_flower_police.py, a drv-net test that covers this use case on any
device that offloads it. The existing police tests either need a switch
topology, only cover the software action, or are tied to a single
driver.

Patch 1 extends Iperf3Runner to send UDP at a given rate and read the
results on the receiver. Patches 2-8 cover the offload itself, and the
last 3 patches check that policing keeps working across channel and ring
changes and a link flap, and next to ntuple steering and RSS contexts.

A device that does not offload a rule or a configuration the test needs
is reported as an expected failure. Missing prerequisites outside the
device, such as the environment or tc support, still skip.

The series was tested on mlx5 (ConnectX-7) in switchdev mode. mlx5 does
not offload peakrate and overhead and has no ntuple filters in
switchdev mode, so those tests XFAIL. police_no_leak skips because the
device accepts all 1025 rules.

# TAP version 13
# 1..22
# ok 1 tc_flower_police.offload_flags
# ok 2 tc_flower_police.police_no_leak # SKIP Device accepted all 1025 rules, cannot fill it
# # Unpoliced UDP rate 200 Mbit/s
# ok 3 tc_flower_police.link_baseline
# ok 4 tc_flower_police.police_rate
# ok 5 tc_flower_police.police_isolation
# ok 6 tc_flower_police.police_dst_prefix
# ok 7 tc_flower_police.police_params.exceed_pipe
# ok 8 tc_flower_police.police_params.peakrate # XFAIL Police parameter not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 9 tc_flower_police.police_params.overhead # XFAIL Police parameter not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 10 tc_flower_police.police_params.pkts_rate
# ok 11 tc_flower_police.police_independent
# ok 12 tc_flower_police.police_shared_action
# ok 13 tc_flower_police.police_priority.slow_first
# ok 14 tc_flower_police.police_priority.fast_first
# ok 15 tc_flower_police.police_delete
# ok 16 tc_flower_police.police_channels
# ok 17 tc_flower_police.police_ring_size
# ok 18 tc_flower_police.police_with_ntuple.ntuple_first # XFAIL Device does not support ntuple-filters
# ok 19 tc_flower_police.police_with_ntuple.police_first # XFAIL Device does not support ntuple-filters
# ok 20 tc_flower_police.police_rss_ctx # XFAIL Device does not support ntuple-filters
# ok 21 tc_flower_police.police_link_flap
# ok 22 tc_flower_police.police_add_while_down
# # Totals: pass:16 fail:0 xfail:5 xpass:0 skip:1 error:0
ok 1 selftests: drivers/net/hw: tc_flower_police.py

Changes in v3:
- Report XFAIL instead of SKIP when the device does not offload a rule
  or refuses a configuration change, following the netdev preference
  for HW tests.
- Patch 2: Build the control rules before adding clsact.
- Patch 3: Drop -force from the refill, so both fills stop at the first
  refused rule, and print tc's error. Explain the 1025 rule limit.
  Reword the commit message to say which leaks the test catches and why
  it waits for police actions to be freed.
- Patch 4: Drop the explicit port and iperf3 check, as Iperf3Runner
  already does both.
- Patch 6: Skip if tc cannot add the action in software. Add
  _xfail_rejected() and keep tc's error in its messages.
- Patch 9: Restore the channel count and ring size only after a
  successful change.
- Patch 10: Turn ntuple-filters on with set_ethtool_feat(). Move the
  channel count change to _require_channels(), and restore it only
  after a successful change.
- Patch 11: Use a udp6 ntuple rule as in patch 10, since some drivers
  do not take ip6 rules with an RSS context.

v2: https://lore.kernel.org/netdev/20261207053305.1619757-1-mohsin.bashr@gmail.com/
v1: https://lore.kernel.org/netdev/20261204000521.3396802-1-mohsin.bashr@gmail.com/

Mohsin Bashir (11):
  selftests: drv-net: Iperf3Runner: Support UDP and server side results
  selftests: drv-net: Add tc-flower police offload test
  selftests: drv-net: tc_flower_police: Test that rules do not leak
  selftests: drv-net: tc_flower_police: Test the policed rate and its
    scope
  selftests: drv-net: tc_flower_police: Test destination prefix rules
  selftests: drv-net: tc_flower_police: Test police parameters
  selftests: drv-net: tc_flower_police: Test multiple policers
  selftests: drv-net: tc_flower_police: Test rule removal
  selftests: drv-net: tc_flower_police: Test policing across
    reconfiguration
  selftests: drv-net: tc_flower_police: Test policing with ntuple
    steering
  selftests: drv-net: tc_flower_police: Test policing with RSS contexts

 .../testing/selftests/drivers/net/hw/Makefile |   1 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../drivers/net/hw/lib/py/__init__.py         |   4 +-
 .../drivers/net/hw/tc_flower_police.py        | 823 ++++++++++++++++++
 .../selftests/drivers/net/lib/py/load.py      |  49 +-
 5 files changed, 864 insertions(+), 15 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/hw/tc_flower_police.py


base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
-- 
2.53.1-Meta

