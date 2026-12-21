Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891958;
	b=oS5S+bmiQB9DXMQS2dOhsgkvHts+VQhM+4Mk74H3fZAxvwcbDXNO9nVGrpWs3awSLLfY
	 k80i1qsa2TgtT4ykPkEgq1sA18GHxO0UfR80o4u0w6Z5CW35Im/h7Sxy/POsxjCWpAtJg
	 ETwXT1hSRclwooWAc+5e0JUFRFmMhuUP6pw7q378DQm75RWsbs7VxJU1KXuuHhlMuAEep
	 wL5rEa3LxcUNjC9c+Yl10ELOUYUCI3/A+2UguH6iD+6dum9BuK73+CeBfR6uDmXn/6xfm
	 e1h9qWQONvBFII7HVOrIT/MngBOCmeGwZEeh1M7Uz8/DNFLixj8gSqhv42JAh/wtddQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iEQqdJSpALZGpNeRSnvPI/rQRZdKPdpxPg6t3KzO8pM=;
	b=tv3nLJxQy8um0lQwUCixzEZFlnU4YrouyV1aOtKjvtrH5wI6ntaAtpQPhvqfo1vHqlzE
	 YbllC64rPzRBxM+MiK95/87IkIX2VXHYcGVbZe//6Pov95Hgyy0VFFH1F75qyxJsgHEDc
	 FyRhSRcaSa8jrm8tUedD9ufR1s/ZXRP91x46CK2VB5MMVGstp4nFAZsEhkNGul9D4mu3V
	 4f9XKzj4C2sJqYqTeFOyrYt/5DCGCqRQUipnvv3SQk2C64zlG42rz71QMzVQX6VlqzI3v
	 WKsQUDlewvfiNRxWscq7UTeBkc2UbCmhr0Hwab8Wv2zmmrQwrvp33i/JZOpud6Yl7aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfC6ozJm;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1D8606A330
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 22:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD1D8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfC6ozJm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso359441eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 14:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891957; x=1798496757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iEQqdJSpALZGpNeRSnvPI/rQRZdKPdpxPg6t3KzO8pM=;
        b=jfC6ozJmM/yG9FqZdm6Xvw4GOdGRdJunFX5njtrxdGNNfpXObJlNlZ0JBNF0Tu2dWN
         CUDF1RnBa3+zNFvT20gykqcbjGMkKFGF06Ds6OKXcQkDG1vmd8Dg6u0g1wtYv1VUtyWJ
         A5J20CEN+ZKmo+cF3Z7bVB4PX+EAgBsiJ9usxF6h4CBCjQeyDpunm2MhSYtCLgGnvXxL
         7WATq9IcLrENhwqwUen2h0z03iUigoIBszwSfJrmJ6HutVgtg7S5yg2xxzVpM16OdbJr
         /XQTk49rJIfMeFThGZksrLX/unsLVxOyd2hakcRv3GvNyNioZLCgzKY3+GD1cHn2V/VQ
         ET6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891957; x=1798496757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEQqdJSpALZGpNeRSnvPI/rQRZdKPdpxPg6t3KzO8pM=;
        b=cgif10x/M7n7TXZshuDycEEW0tcnhYBPM5XRrIIrH0fX+kfQ2sQq1wDP47GUPLpP19
         xtXxQeQmy3Si2+5mpqZlQwy6iydzDf71RATRQimbfYcGQ8vvGNIvqPCju9b/LAb7ko2J
         Z+MQTUEZoaYtSiaXShq8j1Z9JqDNXNzll4uForta+EA5877ilKh+WFTodafuzIo3BGOH
         YZvQFKF91jYeA3uKjaft0fAqM2zvnPYXRnxVzOaqH4oikAobyi+Zcg1z+vP+SS+9Edsd
         GRi1UFnqe9QqxGO52Y7a0ABwj11whw7d1+HziFLlSOoc79R8jSkLYvoxAkH1uLUpQC1d
         oRIw==
X-Forwarded-Encrypted: i=1; AL+hErEzGS5GNORzTQz49ZpVAI+y4rErlqDGGGkYWBc1dRzgwI4K5C9q887fzxrKoamPuOLiGiXZ7j5vWLA8wYrdv7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN/9goFXK+4ysi2G6mClAzyq0hWcv6Am3wjp1p+N321a0tVpD7
	zQR31JAW1uoASk4EAE2mzFOEruyhR1uuMyOcBtvjAhnsnI247cUqlRmP
X-Gm-Gg: AZFdTZclPVTmP9/NphC+tVAG/k/OZFB2rAt6GfbdB2isuyyKMBT9wiykPlmuxbNNbhT
	r6xeTy8sTrEpCpwecnXAqlkOcmNCXKHTlVY9HBTAYPlaU6ZqR1XeeWVUurjQqUn4aS6EI+bi8+G
	R9UxIWNAzSouKVvcaliWPvtoJksmngLKAa51qqX3UBBvoqhlAsR8xar4i6VTEJS3CEZcPT2gTXY
	eivWQ4GanCGI7B+Hdw1R73zsEAhJHswQf94TAp2miU5+/Rp1ee7cmtgi1nhA00oLzLRL7Ain1W2
	xkS/Q1f93WClkChQBz8480A6KKyALFXsSpFf0sGRz0F6zNqwBvqPOW14yZtmVV4ZcoStUch/EXL
	Xs3BNGSVTOzKeBGxCPK1iIGdXIGv5WHKqc+DadrcO73ZVYNj0KfWH+hQLZZ8GOJlCX17FnqQBD/
	IHLtTIqzwptQKOQkYjfhlhGKcudl8uTH3UwcAYyfG9A6v0rN/VAwew8iNhzxVgzvfhMRTJ3d79I
	6nlW6UfvPJdHZyDy5LM8LgVQGAsTtVoG7Vs1IOR0aHoEpD9GEXx/+/LBYwgwx8DipJDrnKdqNTu
	/qqyEHabRGcxZUDhFIhC5SBfDIQ8juhAX9WIMnGPjO/BbU1EMBG58BVygbh8W7b87I3y45Qp6Xs
	pzzwEKwW/YbWgeYtQwkm8IlMUuoapHHjBOO/PT2vJF9dxscmNTCgyb7jE52UE+r+Hfw==
X-Received: by 2002:a05:7300:a14c:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a9a0d4ac4mr13560791eec.9.1797891956567;
        Mon, 21 Dec 2026 14:25:56 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:54e1:5940:431c:d33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm29120516eec.13.2026.12.21.14.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:25:56 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Petr Machata <petrm@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	magomedov.murat@gmail.com
Subject: [RFC PATCH net-next 0/2] vxlan: FDB entries with a different source VNI
Date: Mon, 21 Dec 2026 14:25:52 -0800
Message-ID: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Hi,

I added an FDB entry with src_vni 300 on a VXLAN device with VNI 100
and no "external" flag. "bridge fdb show" listed the entry, but
"bridge fdb get" could not find it and frames to that MAC did not use
it. Adding the same MAC without src_vni created a second entry.

Commit 3ad7a4b141eb [1] added src_vni so that one FDB could hold the
same MAC on several VNIs. For FDB adds, bridge(8) says src_vni is used
only in external mode [2].

On devices without "external", lookup used to match the MAC alone.
Since the switch to rhashtable in 1f763fa808e9 [3], lookup also uses
the device VNI. In this example the kernel stores 300 but looks for 100.

I see two ways to make the two agree:

 a) store the device VNI in this case, or
 b) reject a source VNI that differs from the device VNI.

Which would you prefer?

Patch 1 does (a), because the request worked before that commit. It
has a cost. Even before the lookup change, "bridge fdb flush" with
src_vni 300 [4] removed this entry. With patch 1, src_vni 100 removes it
instead. Link down also changes: a dynamic entry with an all-zero MAC
and the same mismatch now stays in the FDB.

What I may have wrong:

- I have no report of this from a real deployment. I found it while
  testing bridge commands with nlcapgen. Perhaps nothing sends such a
  request.
- I ran FRR 10.7.1 with one L2 VNI on a device without "external".
  As I read its source [5], and in that run, it sends the device VNI
  as the source VNI. It behaved the same on net-next and with
  patch 1. On net it also behaved the same with a test change that
  does (b). I did not test L3 VNIs, multihoming or other senders. I
  looked because an earlier rejection in this code refused entries
  that FRR installs [6] and was removed [7].
- I based this on net-next because (a) changes behaviour and there
  is no Fixes tag. The lookup changed in v6.16. Should it go to net
  instead?

Three pings to the MAC over the VXLAN device, with the entry above:

  parent of 1f763fa808e9    3 replies
  1f763fa808e9              0 replies, 3 dropped on transmit
  net-next at 73726e7bf8e6  0 replies, 3 dropped on transmit
  net-next with patch 1     3 replies

These ran in QEMU over veth. Earlier, on net at 3a45af2378af, I ran
the same test with two cabled ConnectX-4 Lx ports (mlx5) carrying the
VXLAN packets: 0 replies without patch 1 and 3 with it. A distribution
7.3.5 kernel behaved like unpatched net there. I did not test the
mlxsw offload path.

In QEMU with KASAN and lockdep, the test in patch 2 failed on net-next
and passed with patch 1. fdb_flush.sh, test_vxlan_vnifiltering.sh,
test_vxlan_mdb.sh, test_vxlan_under_vrf.sh, test_vxlan_nolocalbypass.sh,
the FDB nexthop group tests in fib_nexthops.sh, and vxlan_bridge_1d.sh
and vxlan_bridge_1q.sh passed on both kernels.

References:

[1] vxlan: support fdb and learning in COLLECT_METADATA mode (2017)
    https://lore.kernel.org/netdev/1485932395-58422-3-git-send-email-roopa@cumulusnetworks.com/
[2] bridge: fdb: add support for src_vni option (iproute2
    c5b176e5ba1f, 2019)
    https://lore.kernel.org/netdev/1551677192-6244-1-git-send-email-roopa@cumulusnetworks.com/
[3] vxlan: Convert FDB table to rhashtable (2025)
    https://lore.kernel.org/netdev/20250415121143.345227-16-idosch@nvidia.com/
[4] vxlan: vxlan_core: Support FDB flushing by source VNI
    (a0f89d5e68b6, 2023)
    https://lore.kernel.org/netdev/20231009100618.2911374-6-amcohen@nvidia.com/
[5] https://github.com/FRRouting/frr/blob/frr-10.7.1/zebra/rt_netlink.c#L4009-L4035
[6] [REGRESSION] vxlan: duplicate ICMP replies with nexthop FDB
    entries after 3fa64d86fc64 (2026)
    https://lore.kernel.org/netdev/20261028142928.GA8406@techfak.de/
[7] vxlan: Stop rejecting dynamic FDB entries with a nexthop ID
    (7308ef8b4a67, 2026)
    https://lore.kernel.org/netdev/20261030133750.28668-1-idosch@nvidia.com/

AI coding assistants (Claude and Codex) helped to find the cause, to
write and review the patches and this email, and to rerun the tests.

Thanks,
Dave

Dave Seddon (2):
  vxlan: use the device VNI for an FDB entry added with a source VNI
  selftests: net: vxlan: test src_vni without external mode

 drivers/net/vxlan/vxlan_core.c                |  7 ++-
 .../net/test_vxlan_fdb_changelink.sh          | 47 +++++++++++++++++++
 2 files changed, 52 insertions(+), 2 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.56.0

