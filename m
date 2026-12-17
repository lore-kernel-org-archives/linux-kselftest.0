Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550316;
	b=PyebMTBZC2RsAQCb4nkOuLc3dNy65/3BfoM1dIsD5ZNKIqb5ZoBs6dACKcpcRpxz2zJS
	 lCIbyw4mjnP80gPKHF+0R92FR9V09dIptfEW1+9zY3bxPt7zsqAy1nRTeI1Sp1/HnkrgT
	 XpKNVs8EOXWHflZP15CpERZrqDYSDA1OuiGNySGQA2XrREi51sRzyn0WgIWacmpC9yPHm
	 a7xdGwewiz0RT5qsJFuGUnanr/M5aaRWguIaZcC7n+deDnAlKrq/FVXsfzHKaiTKjuag/
	 jfZcUIT9YBnJcGISc03Su/vr2ZluazESWEGSAvsK0JWxLeQbvMvLwJdiqp+KzP1bjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=ri9qQaWmIbpUhm+zSJeSWgOkaWEhFC4EFQQNYNMkAOI=;
	b=KweHWPRGw7C87RVZCjPar6JMSDOjmaNieNEzL6O6rDAR8L3ulle+lJzdk2+TNZ9+HBQu
	 aP+NdejEdSip/ppIYNtFuGZ7FsB0QXh4haMmkQZNF+UoHkDzVpIrw8EDmtyRKo7dR/+0O
	 QGwVyi0Q9LDnur48MC/Kgu9GDE2HqZknhchhHOpjcEaSTh+EUSR1qJoez5y9gjWl+ho6J
	 K3P8evlo9dkrmuLLKF7xVTb99R7JFMBGuCDGiS1fmJbw8iYdnDy8ixIAc47EduNIekfLC
	 DY16r+24XG2PuyQKL5OvnrAWzMUHPwRdRCu/a4Jh9c6+AiMCFTVUL1AaIo6ESZPKdXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="dpkNB+7/";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607D0606A32F;
	Thu, 17 Dec 2026 23:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607D0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=dpkNB+7/
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMhIK1304906;
	Thu, 17 Dec 2026 15:31:50 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=ri9qQaWmIbpUhm+zSJeSWgOkaWEhFC4EFQQNY
	NMkAOI=; b=dpkNB+7/F7YcuvmulV+1MDzoyan+wzoztfo5QpflCKj56+DuJ/2Gv
	5tNKZT66sF8PDee5VtKaevfEysmNmy8Bydu5RzESHJnN2MBhs2JOZB2j+scT/Jdv
	IbgkCTyQ6uGHk256bX7wCTlpZL7p7mjgnD2PvDW8cxwHqMQ1F7oNEUdGF7l1guhv
	Ck340nf8t4+cYQmIoo19V8xSHoez9UWEaY89MJiIK0wpFf+kOFtI+a90d+6KHvAP
	tGNIatkcbmKCMXIwuWh9T8It6iE/iMdo7TiHbSs4jVoKFjNcb00/bHfUrz0DY0BS
	e3fkzBuQZme4fNCi96URtXbsOOCcehIjg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmad06300-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:31:50 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::487c) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:31:49 +0000
From: Todd Freed <toddfreed@meta.com>
To: <netdev@vger.kernel.org>
CC: David Ahern <dsahern@kernel.org>,
        Stephen Hemminger
	<stephen@networkplumber.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko
	<jiri@resnulli.us>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>,
        Jakub Kicinski <kuba@kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: [PATCH iproute2-next v3 2/3] tc: add the psp action
Date: Thu, 17 Dec 2026 15:31:34 -0800
Message-ID: <20261217233143.3003900-2-toddfreed@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261217-tc-psp-v3-0-toddfreed@meta.com>
References: <20261217-tc-psp-v3-0-toddfreed@meta.com>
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
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX/JD8nmpazoG0
 EMOVKSlBsmSkiyRy07qdWuKBgaBZhswXQAfbHaM97icYIE5ySOvq8otz9Q/RNL1N+SxBRUDgcoe
 AMFb1UyyfXCCjqLfAndscb8Gz10DkmlWq5Yok5HC5Piz2W4a9Fe3bJowiiOPsxVqVHcrK6fwtDu
 i+gysRnZ2p543KyfHgAN4BxweeAtji25WyZCVdjKyX20//w58yWxAqGQAcnSayZXZbeYEL1DsDy
 iMtVVZKEPSgLLa1GNl26ZVVhV91KqT4UE93Gs4tyWQLnfuLF+VbCcPLj8ftIOWeRrdyKUX45pA3
 zZrF4AdQkGoyzOciUmxi+HORrkPH3t7YaGjB/XJU1RnbccLZnoIhMSkZtm3/KuvwhiORc6gLxrF
 pMrBZLDoMFYgvFeZ/sh7EUpMg5OjRmvh+/846lCSFa5JW6PsdJ8362UXXtuVlXDZFda5gWjxJ5U
 QEtYX4PWEPXzx44MYzg==
X-Proofpoint-ORIG-GUID: e3PTRXMk4r8Br1tOaEOdBWuPd73dJwXP
X-Authority-Analysis: v=2.4 cv=dt5OmFg4 c=1 sm=1 tr=0 ts=6b2470e6 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=JnKecZnUtZousrUlYMGU:22 a=VabnemYjAAAA:8 a=3zcZNdcuQchOKxZSp4AA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: e3PTRXMk4r8Br1tOaEOdBWuPd73dJwXP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX7p8oYqbCVoYW
 BPNzThPpoCXU4TxubOeTq5WMUc7s76r6wG4Xtfu0J5HU+aTyBSiZ491IAqukYj4iXgOokHGNIST
 YYDRUysaM0WKpY5VQ/uYPTq5pPrqxMQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

The psp action is for PSP tunnel mode, with the PSP tunnel device (ip
link add DEV type psp), which works like a vxlan or geneve device in
external mode:

  psp encap assoc ID dst_ip ADDR [src_ip ADDR] [tos TOS] [ttl TTL]
      gives the packet a PSP Tx association, created with assoc-add
      over the PSP netlink family, and the outer addresses of the
      tunnel, like tunnel_key set. A driver offloads it with the
      redirect to the PSP tunnel device which follows it, as one
      encapsulation: the device adds the outer headers and encrypts.
      encap is offload only, and requires skip_sw.

  psp decap
      removes the PSP Rx state of a packet which a PSP device
      decrypted, so that the rule can redirect it. decap is offload
      only too, but can't require skip_sw, like other rules on a tunnel
      device. In software, it drops the packet.

decap takes no association. To take only the packets of one Rx SPI, from
rx-spi-alloc, a rule matches flower psp_spi, psp_ver and psp_dev.

In JSON, the verb is psp_action. The action is documented in tc-psp(8).

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 man/man8/tc-psp.8 | 166 ++++++++++++++++++++++++++++++
 tc/Makefile       |   1 +
 tc/m_psp.c        | 252 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 419 insertions(+)
 create mode 100644 man/man8/tc-psp.8
 create mode 100644 tc/m_psp.c

diff --git a/man/man8/tc-psp.8 b/man/man8/tc-psp.8
new file mode 100644
index 000000000000..7262f3f695e3
--- /dev/null
+++ b/man/man8/tc-psp.8
@@ -0,0 +1,166 @@
+.TH "PSP action in tc" 8 "9 Dec 2026" "iproute2" "Linux"
+
+.SH NAME
+psp - PSP tunnel mode action
+.SH SYNOPSIS
+.in +8
+.ti -8
+.BR tc " ... " "action psp" " { "
+.BI "encap assoc" " ASSOC_ID"
+.BI dst_ip " ADDR"
+.RB "[ " src_ip
+.IR ADDR " ] [ "
+.B tos
+.IR TOS " ] [ "
+.B ttl
+.IR TTL " ]"
+.RB " | " decap " } [ "
+.IR CONTROL " ] [ "
+.BI index " INDEX"
+.RB " ]"
+
+.ti -8
+.BR tc " ... " "action psp index"
+.I INDEX
+
+.ti -8
+.IR CONTROL " := { "
+.BR reclassify " | " pipe " | " drop " | " continue " | " pass " | " goto " " chain " " CHAIN_INDEX " | " jump " " JUMP_COUNT " }"
+.SH DESCRIPTION
+The
+.B psp
+action is for PSP (PSP Security Protocol) tunnel mode, with keys from the PSP
+netlink family: Rx SPIs and their keys from rx-spi-alloc, and Tx associations
+from assoc-add (assoc-get, assoc-del). The PSP device encrypts and decrypts
+the packets, and a PSP tunnel device
+.RB ( "ip link add DEV type psp" )
+receives the decrypted packets.
+.SH OPTIONS
+.TP
+.BI "encap assoc" " ASSOC_ID " "dst_ip" " ADDR"
+Attach the Tx association
+.IR ASSOC_ID ,
+created with the PSP netlink
+.B assoc-add
+command, and the outer addresses of the tunnel to the packet, like
+.BR "tunnel_key set" ,
+followed by a redirect to the PSP tunnel device
+.RB ( "mirred egress redirect" ).
+A driver offloads the two as one encapsulation, and the device adds the outer
+headers and encrypts the packet. encap is offload only: it requires
+.BR skip_sw .
+.TP
+.BI src_ip " ADDR"
+The outer source address. By default, the route to
+.B dst_ip
+selects one.
+.TP
+.BI tos " TOS"
+The TOS (traffic class) of the outer header.
+.TP
+.BI ttl " TTL"
+The TTL (hop limit) of the outer header. By default, the route's.
+.TP
+.B decap
+Remove the PSP Rx state of a packet which the PSP device decrypted, so that
+the rule can redirect it, e.g. to a VF's representor. The rules which
+decapsulate go on the ingress of the PSP tunnel device, which receives the
+inner packets. decap is offload only too, but can't require
+.BR skip_sw ,
+which the rules of the PSP tunnel device, like those of any tunnel device,
+can't have: in software, it drops the packet. To take only the packets
+corresponding to one rx-spi-alloc, match packets with the
+.BR flower " keys " psp_spi ", " psp_ver " and " psp_dev .
+.IP
+An SPI from
+.B rx-spi-alloc
+is valid until the PSP device's key has been rotated twice. After that, the
+device can allocate the same SPI value again, and a rule which still matches it
+takes the packets of the new allocation. Delete such rules before the second
+key rotation after the allocation; the PSP netlink family notifies each key
+rotation
+.RB ( key-rotate-ntf ).
+.TP
+.I CONTROL
+How to continue after this action, see
+.BR tc-actions (8).
+The default is
+.BR pipe .
+.TP
+.BI index " INDEX"
+Use the action of index
+.IR INDEX ,
+to create it, or to reference an existing one. Without
+.B encap
+or
+.BR decap ,
+reference an existing action.
+.SH EXAMPLES
+Send the traffic of the VF behind representor eth1 through a PSP tunnel to
+2001:db8::2, with Tx association 3:
+
+.RS
+.EX
+ip link add psp0 type psp
+ip link set psp0 up
+tc filter add dev eth1 ingress protocol ipv6 flower skip_sw \\
+	action psp encap assoc 3 src_ip 2001:db8::1 dst_ip 2001:db8::2 \\
+	action mirred egress redirect dev psp0
+.EE
+.RE
+
+Take the packets which the PSP device (ID 1) decrypted with an SPI from
+rx-spi-alloc, remove their PSP state, and send them to the VF:
+
+.RS
+.EX
+tc filter add dev psp0 ingress protocol ipv6 flower \\
+	psp_spi 0x80000001 psp_ver 0 psp_dev 1 \\
+	action psp decap \\
+	action vlan push_eth dst_mac 02:00:00:00:00:01 src_mac 02:00:00:00:00:fe \\
+	action mirred egress redirect dev eth1
+.EE
+.RE
+
+Drop the rest of what PSP devices decrypted, behind the decap rules
+(psp_spi 0/0 matches the packets of every PSP device):
+
+.RS
+.EX
+tc filter add dev psp0 ingress protocol all pref 100 \\
+	flower psp_spi 0/0 action drop
+.EE
+.RE
+
+The rules of the PSP tunnel device can't be added with
+.BR skip_sw ,
+as for any tunnel device: a driver which supports PSP offloads them, and they
+are also kept in software.
+.B in_hw
+.RB ( "tc filter show" )
+shows that a rule is offloaded. Offloaded, the catch-all drops these packets
+in the device, and only its hardware counter
+.RB ( "tc -s" )
+shows them. To inspect them, add the catch-all with
+.B skip_hw
+instead, or remove it: they then reach the PSP tunnel device in software,
+where packet capture (e.g.
+.BR "tcpdump -i psp0" )
+sees them before they are dropped. With the
+.B skip_hw
+catch-all, its software counter counts them. Without a catch-all, the PSP
+tunnel device drops them after its tc rules, and counts them in its
+rx_dropped.
+
+.RS
+.EX
+tc filter add dev psp0 ingress protocol all pref 100 \\
+	flower skip_hw psp_spi 0/0 action drop
+.EE
+.RE
+.SH SEE ALSO
+.BR tc (8),
+.BR tc-actions (8),
+.BR tc-flower (8),
+.BR tc-mirred (8),
+.BR tc-tunnel_key (8)
diff --git a/tc/Makefile b/tc/Makefile
index 8414f95d4b32..8c43e77f3cde 100644
--- a/tc/Makefile
+++ b/tc/Makefile
@@ -49,6 +49,7 @@ TCMODULES += m_ctinfo.o
 TCMODULES += m_bpf.o
 TCMODULES += m_tunnel_key.o
 TCMODULES += m_sample.o
+TCMODULES += m_psp.o
 TCMODULES += m_ct.o
 TCMODULES += m_gate.o
 TCMODULES += p_ip.o
diff --git a/tc/m_psp.c b/tc/m_psp.c
new file mode 100644
index 000000000000..0c081cf33d50
--- /dev/null
+++ b/tc/m_psp.c
@@ -0,0 +1,252 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * m_psp.c		PSP encryption action
+ */
+
+#include <stdio.h>
+#include "utils.h"
+#include "tc_util.h"
+#include "tc_common.h"
+#include <linux/tc_act/tc_psp.h>
+
+static void explain(void)
+{
+	fprintf(stderr,
+		"Usage: psp encap assoc ASSOC_ID dst_ip ADDR [src_ip ADDR] [tos TOS]\n"
+		"                 [ttl TTL] [CONTROL] [index INDEX]\n"
+		"       psp decap [CONTROL] [index INDEX]\n"
+		"       psp index INDEX\n"
+		"where:\n"
+		"\tASSOC_ID := ID of a Tx association, from PSP netlink assoc-add\n"
+		"\tADDR := outer IPv4 or IPv6 address: send the packet to a PSP\n"
+		"\t        tunnel device (ip link add DEV type psp) next\n"
+		"\tencap is offload only: it requires skip_sw\n"
+		"\tdecap takes no association: match the packets with flower\n"
+		"\tpsp_spi, psp_ver and psp_dev\n"
+		"\tCONTROL := reclassify | pipe | drop | continue | pass |\n"
+		"\t           goto chain <CHAIN_INDEX> | jump <JUMP_COUNT>\n");
+}
+
+static void usage(void)
+{
+	explain();
+	exit(-1);
+}
+
+static int psp_set_action(__u32 *action, __u32 a)
+{
+	if (*action && *action != a) {
+		fprintf(stderr, "psp: only one of \"encap\" and \"decap\"\n");
+		return -1;
+	}
+	*action = a;
+	return 0;
+}
+
+static int parse_psp(const struct action_util *a, int *argc_p, char ***argv_p,
+		     int tca_id, struct nlmsghdr *n)
+{
+	struct tc_psp p = { 0 };
+	bool assoc_set = false;
+	__u32 action = 0;
+	char **argv = *argv_p;
+	struct rtattr *tail;
+	int argc = *argc_p;
+	inet_prefix src = { .family = AF_UNSPEC };
+	inet_prefix dst = { .family = AF_UNSPEC };
+	int tos = -1, ttl = -1;
+	__u32 assoc;
+
+	if (strcmp(*argv, "psp") != 0)
+		return -1;
+	NEXT_ARG();
+
+	while (argc > 0) {
+		if (strcmp(*argv, "encap") == 0) {
+			if (psp_set_action(&action, TCA_PSP_ACT_ENCAP))
+				return -1;
+		} else if (strcmp(*argv, "decap") == 0) {
+			if (psp_set_action(&action, TCA_PSP_ACT_DECAP))
+				return -1;
+		} else if (strcmp(*argv, "assoc") == 0) {
+			NEXT_ARG();
+			if (assoc_set)
+				duparg("assoc", *argv);
+			if (get_u32(&assoc, *argv, 0)) {
+				fprintf(stderr, "psp: Illegal \"assoc\"\n");
+				return -1;
+			}
+			assoc_set = true;
+		} else if (strcmp(*argv, "src_ip") == 0) {
+			NEXT_ARG();
+			if (src.family != AF_UNSPEC)
+				duparg("src_ip", *argv);
+			get_addr(&src, *argv, AF_UNSPEC);
+			if (src.family != AF_INET && src.family != AF_INET6)
+				invarg("invalid address", *argv);
+		} else if (strcmp(*argv, "dst_ip") == 0) {
+			NEXT_ARG();
+			if (dst.family != AF_UNSPEC)
+				duparg("dst_ip", *argv);
+			get_addr(&dst, *argv, AF_UNSPEC);
+			if (dst.family != AF_INET && dst.family != AF_INET6)
+				invarg("invalid address", *argv);
+		} else if (strcmp(*argv, "tos") == 0) {
+			__u8 v;
+
+			NEXT_ARG();
+			if (tos >= 0)
+				duparg("tos", *argv);
+			if (get_u8(&v, *argv, 0)) {
+				fprintf(stderr, "psp: Illegal \"tos\"\n");
+				return -1;
+			}
+			tos = v;
+		} else if (strcmp(*argv, "ttl") == 0) {
+			__u8 v;
+
+			NEXT_ARG();
+			if (ttl >= 0)
+				duparg("ttl", *argv);
+			if (get_u8(&v, *argv, 0)) {
+				fprintf(stderr, "psp: Illegal \"ttl\"\n");
+				return -1;
+			}
+			ttl = v;
+		} else if (strcmp(*argv, "help") == 0) {
+			usage();
+		} else {
+			break;
+		}
+		NEXT_ARG_FWD();
+	}
+
+	parse_action_control_dflt(&argc, &argv, &p.action, false, TC_ACT_PIPE);
+
+	if (argc && strcmp(*argv, "index") == 0) {
+		NEXT_ARG();
+		if (get_u32(&p.index, *argv, 10)) {
+			fprintf(stderr, "psp: Illegal \"index\"\n");
+			return -1;
+		}
+		NEXT_ARG_FWD();
+	}
+
+	/* index alone references an existing action */
+	if (!p.index && !action) {
+		fprintf(stderr, "psp: \"encap\" or \"decap\" required\n");
+		usage();
+	}
+	if (action == TCA_PSP_ACT_ENCAP && !assoc_set) {
+		fprintf(stderr, "psp: \"encap\" requires \"assoc\"\n");
+		usage();
+	}
+	if (action == TCA_PSP_ACT_ENCAP && dst.family == AF_UNSPEC) {
+		fprintf(stderr, "psp: \"encap\" requires \"dst_ip\"\n");
+		usage();
+	}
+	if ((assoc_set || src.family != AF_UNSPEC || dst.family != AF_UNSPEC ||
+	     tos >= 0 || ttl >= 0) && action != TCA_PSP_ACT_ENCAP) {
+		fprintf(stderr,
+			"psp: \"assoc\", \"src_ip\", \"dst_ip\", \"tos\" and \"ttl\" require \"encap\"\n");
+		usage();
+	}
+
+	tail = addattr_nest(n, MAX_MSG, tca_id);
+	addattr_l(n, MAX_MSG, TCA_PSP_PARMS, &p, sizeof(p));
+	if (action)
+		addattr32(n, MAX_MSG, TCA_PSP_ACTION, action);
+	if (assoc_set)
+		addattr32(n, MAX_MSG, TCA_PSP_ASSOC_ID, assoc);
+	if (src.family == AF_INET)
+		addattr_l(n, MAX_MSG, TCA_PSP_ENC_IPV4_SRC, src.data, 4);
+	else if (src.family == AF_INET6)
+		addattr_l(n, MAX_MSG, TCA_PSP_ENC_IPV6_SRC, src.data, 16);
+	if (dst.family == AF_INET)
+		addattr_l(n, MAX_MSG, TCA_PSP_ENC_IPV4_DST, dst.data, 4);
+	else if (dst.family == AF_INET6)
+		addattr_l(n, MAX_MSG, TCA_PSP_ENC_IPV6_DST, dst.data, 16);
+	if (tos >= 0)
+		addattr8(n, MAX_MSG, TCA_PSP_ENC_TOS, tos);
+	if (ttl >= 0)
+		addattr8(n, MAX_MSG, TCA_PSP_ENC_TTL, ttl);
+	addattr_nest_end(n, tail);
+
+	*argc_p = argc;
+	*argv_p = argv;
+	return 0;
+}
+
+static int print_psp(const struct action_util *au, FILE *f, struct rtattr *arg)
+{
+	struct rtattr *tb[TCA_PSP_MAX + 1];
+	struct tc_psp *p;
+
+	print_string(PRINT_ANY, "kind", "%s ", "psp");
+	if (!arg)
+		return 0;
+
+	parse_rtattr_nested(tb, TCA_PSP_MAX, arg);
+	if (!tb[TCA_PSP_PARMS]) {
+		fprintf(stderr, "Missing psp parameters\n");
+		return -1;
+	}
+	p = RTA_DATA(tb[TCA_PSP_PARMS]);
+	if (tb[TCA_PSP_ACTION]) {
+		__u32 action = rta_getattr_u32(tb[TCA_PSP_ACTION]);
+
+		switch (action) {
+		case TCA_PSP_ACT_ENCAP:
+			print_string(PRINT_ANY, "psp_action", "%s", "encap");
+			break;
+		case TCA_PSP_ACT_DECAP:
+			print_string(PRINT_ANY, "psp_action", "%s", "decap");
+			break;
+		default:
+			print_string(PRINT_JSON, "psp_action", NULL, "unknown");
+			print_uint(PRINT_FP, NULL, "action %u", action);
+		}
+	}
+	if (tb[TCA_PSP_ASSOC_ID])
+		print_uint(PRINT_ANY, "assoc", " assoc %u",
+			   rta_getattr_u32(tb[TCA_PSP_ASSOC_ID]));
+	if (tb[TCA_PSP_ENC_IPV4_SRC])
+		print_string(PRINT_ANY, "src_ip", " src_ip %s",
+			     rt_addr_n2a_rta(AF_INET, tb[TCA_PSP_ENC_IPV4_SRC]));
+	if (tb[TCA_PSP_ENC_IPV6_SRC])
+		print_string(PRINT_ANY, "src_ip", " src_ip %s",
+			     rt_addr_n2a_rta(AF_INET6, tb[TCA_PSP_ENC_IPV6_SRC]));
+	if (tb[TCA_PSP_ENC_IPV4_DST])
+		print_string(PRINT_ANY, "dst_ip", " dst_ip %s",
+			     rt_addr_n2a_rta(AF_INET, tb[TCA_PSP_ENC_IPV4_DST]));
+	if (tb[TCA_PSP_ENC_IPV6_DST])
+		print_string(PRINT_ANY, "dst_ip", " dst_ip %s",
+			     rt_addr_n2a_rta(AF_INET6, tb[TCA_PSP_ENC_IPV6_DST]));
+	if (tb[TCA_PSP_ENC_TOS] && rta_getattr_u8(tb[TCA_PSP_ENC_TOS]))
+		print_0xhex(PRINT_ANY, "tos", " tos %#llx",
+			    rta_getattr_u8(tb[TCA_PSP_ENC_TOS]));
+	if (tb[TCA_PSP_ENC_TTL] && rta_getattr_u8(tb[TCA_PSP_ENC_TTL]))
+		print_uint(PRINT_ANY, "ttl", " ttl %u",
+			   rta_getattr_u8(tb[TCA_PSP_ENC_TTL]));
+
+	print_action_control(" ", p->action, "");
+
+	print_nl();
+	print_uint(PRINT_ANY, "index", "\t index %u", p->index);
+	print_int(PRINT_ANY, "ref", " ref %d", p->refcnt);
+	print_int(PRINT_ANY, "bind", " bind %d", p->bindcnt);
+
+	if (show_stats && tb[TCA_PSP_TM]) {
+		struct tcf_t *tm = RTA_DATA(tb[TCA_PSP_TM]);
+
+		print_tm(tm);
+	}
+	print_nl();
+	return 0;
+}
+
+struct action_util psp_action_util = {
+	.id = "psp",
+	.parse_aopt = parse_psp,
+	.print_aopt = print_psp,
+};
-- 
2.53.1-Meta

