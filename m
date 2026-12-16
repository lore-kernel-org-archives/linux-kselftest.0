Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397894;
	b=EYpTqrVYO/3qvv087ujycOYSOL6Ww1zuyxrwsaQNBSxEgp3D+5igQy+sKx7ViSiIiG0D
	 uGiTi71LTqsGhBydQgWjB8LjKOSdpahvqmS/mneVaMZIn4PEpq77GgqkO/Pg38B0hH6xv
	 ueQMQbUt7ZyQe683hq3t36gyJGtcDEkvcJpsYzKwAMw0RI33Q5Xjy9a87vGp3ScmM2NeJ
	 kO6x64wtGr4Gs414pboxfxpm7ctcOUPmQnJUhWgrMbeqbLO5vGHehYheMFMviUTuFntIZ
	 vXQUpTF83/SivaVgD6Afhr7lX2HMKPWu5IMy2j1dqFbIocUoRSvjmKOMfaLMTzLnXpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397894;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WXwFfbMYrGmqD+N7WT+Nf+q3NmW4KlmdWHNNTsUwxuM=;
	b=oYcNr4lhWUgLZDZzRVlppIAdjp43ywtliVreMkC8AD0D8KXfo0afq35C1a4QHNqFeq3e
	 cgd5SJdI8X/t1p8Fn72gBMfyzMfAI9QCPX/jSDM//fkEu2Mg0eqtOJSJFj9qdHtzM3xmO
	 zsLK3w+5DSjLOwYiaczOTr1e/Uc2JhrOfC8npG0YYozVRHuMLzJp/yfUNX8nkYAnZTcEZ
	 aWhWyDbB97SuyMn8eKLJRY36Zr25IVwHfzECN29wzRA0tNuL0xw3Uh3rxj9BhsCPPEwty
	 EnV3lXk5MXIDhDdLrc1chaiwJ5FCS4D/mmDhLToGMv/E6EcNqilhDocnUQh3qdWANsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=fqbuT9Z2;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564B2606A31D;
	Wed, 16 Dec 2026 05:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=fqbuT9Z2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797397882;
	bh=WXwFfbMYrGmqD+N7WT+Nf+q3NmW4KlmdWHNNTsUwxuM=;
	h=From:To:Cc:Subject:Date;
	b=fqbuT9Z2Ztf9ZJ+1D1joK7dSmlm6FSu6+HJbr9PeBNIGd6nHA1PANlWb7Rnn4x+gD
	 Hw+BF1MtpLVoOHgqV7oxCsvwIZBO3vgUTbkC6VsNp+nga/ErRya4kNanRDM+8IS2m3
	 3YiAMT9weSyPfQpFmwkX6scrqia53VNzX+3l3v9g=
Received: from plucky.tail0b73e1.ts.net ([64.186.242.134])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2C8010A2; Wed, 16 Dec 2026 13:11:08 +0800
X-QQ-mid: xmsmtpt1797397868tpvylilvy
Message-ID: <tencent_C05197312F90A1A6F69C73709306B9E5B809@qq.com>
X-QQ-XMAILINFO: MhuDRcyZD1zbDmQfZpdIBZ9KvBHbax59ocdGpwGlv77kffLr35bL8ygPIDbqYn
	 tydC6/iqnDQtKaieuA7j58yQCN2n/QtC1LcLlgw4faLFfJJKFO0K2GERsy5cKOC3iaOWfmGcg1ID
	 aNnBOCn98/5b9YP8L8F7v5FHlv7fj53e/6nvpCQUCZ13xSBigQZuye2KOBAZlENV0tL/Dl27HzJ5
	 0kYuIhu5SoHPBn/BJd80i1P86gk8si4k5XH4YMcr7kCXfmK8Seeeo1Fkk57jbeiPkPiGk3SQstFa
	 3RDBx0Z4+EqEFCcZY5KRbTvPgDB9bcm97uk25CVxMMbv8eKl6YnuwF7DlrWAks1vcBCMi3xE5yjv
	 ZSFd2E6l9O9ecmIdvbf94yuRmoYyPv2n+sNrU2jI5Pg9JbiIpHY8toaHKXX1g7iAfKLhaGTUdBUl
	 n/nony63YzHuhQRgzxZ9WtKGIVG4YYa80nsw+8GAdl+qYCJGNpBm1Eu/o9KaCjjPl8/fx7u25+jb
	 zck9kWN8jR8NQGwUvnT+6uSn5O3UQjZZoizMlQgO/e3dKVxFQPTXIdGZT7p+HnW6o2oj3cRp6SZU
	 TtLUjAge9xTTtK2+5cqdC2ZMPACSymPApsW6oD3xFxX3YatYgHuyTgMNCVkw7w4fwZMdi+W/a3/E
	 vXObVPMNXh1/mDiddryBDCBKfvuAdobcS/yxyx52Cpso1A4MQvSoxlvMNPy5vSwzz7Ftwy2+hkqu
	 xI8FCC/2QkhDxf8wr8LXl8Oe4a1tNWcgH2pamBYQWz6ey2+UNJe8QQbxvqY9uLsNidnT2/nGVLA5
	 S8906zlcdjYoMO9jGWrBPC8XFmSyCX48oa8kl6t48+T4r8d5Jc6Eb93jv9/pdTi/KtTQJSljXeqJ
	 NBbxJNWMLPT8kUKVE6XoDfcAJBn5QGx6xYC9/lhGKPK41Yn+GUlGDA5ELKzegR+3uDnlJM3MybJP
	 QEM0vgo/Pke/ee1UdYfEHMIf5TJmxwH9Ruh9w/rFnsSZqZY6tdATEC/uC6rROiRGc5T/Ek54pfbG
	 o2gDkRR874GEGn7UVIa+LaaUHphtCj4VlbM6daj3kQvnOssJ8F0nx1c/1q2fFEby80QKqO6sRl/A
	 /wViaaWEUelLIj0FXXHYekJB6D1RuNvrcXQh+rnR2J0VKVDbpXGHVddfnX5PZ2VhBNjx9dsIydPB
	 hvG1J6fueAhlxISg==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Zhenchen Wang <zhenchenwang@foxmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhenchen Wang <zhenchenwang@foxmail.com>
Subject: [PATCH net-next 0/5] net: scrub skbs before delivery to upper devices in another netns
Date: Tue, 15 Dec 2026 21:11:02 -0800
X-OQ-MSGID: <20261216051107.1248419-1-zhenchenwang@foxmail.com>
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

VLAN, macvlan and ipvlan devices can be in a different network
namespace from their lower device. On receive, they switch skb->dev
to the upper device without scrubbing the skb. Metadata set in the
lower namespace, such as skb->mark from a tc filter, then enters the
upper namespace and can match routing or netfilter rules there.
veth and netkit already scrub skbs when the namespaces differ.

Add dev_scrub_upper_xnet() and call it on the receive paths of the
three drivers. For devices in different namespaces it calls
skb_scrub_packet(skb, true) and clears skb->priority, matching
____dev_forward_skb(). It keeps skb->pkt_type, needed by the VLAN
PACKET_OTHERHOST check, and skb->tstamp, since processing can resume
past the software timestamp check. Same-namespace delivery is
unchanged.

Scope

Only the receive direction is covered. VLAN and macvlan transmit
paths are left unchanged because an earlier attempt to scrub there
(8a83a00b0735) was reverted (59b9997baba5): it dropped dst
unconditionally, breaking qeth on s390. ipvlan already scrubs
transmit through ipvlan_skb_crossing_ns(); L3S mode uses a separate
receive hook and is not changed.

Compatibility

This targets net-next because it changes long-standing behavior:
configurations that rely on marks or priorities from another
namespace may stop working. Commit 83134ef46093 ("netkit: Add option
for scrubbing skb meta data") made this configurable for netkit so
BPF programs can keep both fields. Here I clear both whenever the
namespaces differ, as veth does, without adding a per-device option.

Testing

upper_netns_scrub.sh sets mark 0x1234 and priority 1:2 with tc on the
lower device, then counts matching ICMP echo requests with nftables
on the upper device. On the baseline, the four same-namespace cases
pass and the four cross-namespace cases fail; with this series all
eight pass, both on net-next and with net merged. Disabling
CONFIG_NET_SCH_INGRESS or CONFIG_NET_ACT_SKBEDIT makes all eight fail
at tc setup. macvlan_mcast_shared_mac.sh passes on all three kernels.

Across namespaces, requests keeping the original mark fall from 3/3
to 0/3 for VLAN, macvlan (unicast, source, VEPA and bridge multicast)
and ipvlan L2 unicast; within a namespace the count stays 3/3. The
selftest expects mark and priority to be zero across namespaces.
Within a namespace, macvlan (bridge and source) and ipvlan (L2) keep
both values; VLAN keeps the mark and its default ingress map sets
priority to zero. ipvlan L3 shares the L2 unicast path; ipvlan
multicast is already scrubbed on the baseline.

All three UDP datagrams in each unicast test kept software receive
timestamps (SOF_TIMESTAMPING_RX_SOFTWARE and
SOF_TIMESTAMPING_SOFTWARE) on the baseline and with this series.
Calling skb_scrub_packet() directly lost them across namespaces for
VLAN, macvlan bridge and ipvlan L2.

Builds

x86-64 allmodconfig and allyesconfig built with W=1 and GCC 16.2.1.
The full builds disable CONFIG_WERROR and CONFIG_DRM_WERROR to get past
baseline warnings; Kconfig also disables CONFIG_KVM_WERROR and sets
CONFIG_LD_ORPHAN_WARN_LEVEL to warn. All warnings reproduce on the
baseline, and the networking objects touched here build without
warnings with CONFIG_WERROR=y in both configs.

Merge conflict

Patch 3 conflicts with two macvlan commits in net:

commit 3b06e1686f15 ("macvlan: drop the conntrack entry of
source-mode clones to fix a double free")
commit 035e85510185 ("macvlan: reset conntrack on broadcast delivery")

Keep nf_reset_ct() before dev_scrub_upper_xnet() at both sites so
same-namespace delivery still resets conntrack. Tests pass with net
merged using this resolution.

I used OpenAI Codex and other coding assistants to trace receive
paths, write the patches and commit messages, and run the tests.

Zhenchen Wang (5):
  net: add dev_scrub_upper_xnet() helper
  vlan: scrub skbs when the real device is in another netns
  macvlan: scrub skbs delivered across network namespaces
  ipvlan: scrub unicast skbs delivered across network namespaces
  selftests: net: test skb scrubbing across network namespaces

 drivers/net/ipvlan/ipvlan_core.c              |  18 +-
 drivers/net/macvlan.c                         |   3 +
 include/linux/netdevice.h                     |  26 +++
 net/8021q/vlan_core.c                         |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/config            |   1 +
 .../selftests/net/upper_netns_scrub.sh        | 211 ++++++++++++++++++
 7 files changed, 253 insertions(+), 8 deletions(-)
 create mode 100755 tools/testing/selftests/net/upper_netns_scrub.sh


base-commit: 80aae0ee2c1cdd80d8233030a9f08f4a3aae5d3d
-- 
2.56.0

