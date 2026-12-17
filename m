Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550309;
	b=F6DgXKRTXc/dazDhstUScEudXRNDVLwtaSKVoWk8R8CtP556+UQVks4sNYqKu9AFRwMT
	 sItdU+cIGcsjKeOJ5k9eR9eh1cd6W959O9J++mmTy5AeZ9X001gA80lRn2PHSSJT8JKRC
	 l4zZkbeCbajfC/AefHOdep4YZp8exPt17nlEqiVfrj9LHommGWsSR56p4V8PygJvnpKZB
	 SdFT4wynAImR70CHt7pXtiFUsXuq0dlXO+3JFt1QsnBkg6DLurGgsDnM+TwVfQznEsQa9
	 UtRdYAyBHnfYMZ2TZiAhv+fVDVaj8eKjTTicWcx0ZSuvUsQzak8Axw4z56ElAXW4Enw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=DdznxHOi+jXYaXOxOYaa/l7PIfV7Uq/PxDleiuY4bhE=;
	b=t6QONPvHf9GN2p63o6pnnZ4LN9YsJXZYX6aQ3pi882qGNHqXPMIHEy7vQXtQqUj8iAHN
	 8c/HaU4J0B59whnMhq2rkd34VgxI9ydG7d0GFXoJUpesxGhJ96ieqiIw1jZndgLaksmR6
	 s8uEE77zjCCVMLhosmHQlLBrmAsTSpdnbLrSjEBopOprUxwl/pJl+zpR3NYVe58X3dfaD
	 fSzFhJevZC0YPDUOECg7jTSPuosB5LwciwCTl4afQvjBV7YryzvzMd0H9AhisOzUEKflE
	 ZNlY6e7aQyQcPeG7El5tlvIJ7s6ydjSivQCns/LUS4IyZzNZjvnt85PzZdUA3aLqKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="N5y/eM1M";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083FB606A31D;
	Thu, 17 Dec 2026 23:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=N5y/eM1M
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMYA72387722;
	Thu, 17 Dec 2026 15:31:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=DdznxHOi+
	jXYaXOxOYaa/l7PIfV7Uq/PxDleiuY4bhE=; b=N5y/eM1MhOSf4hfd7y0idPp0z
	rL3lDvRfEWtDAMLNsvTLxTCu6atAB3ftHNDCKnBIbmTfw+sIlcubpkP5+48dYvLO
	ilLWFskknw5xc+PBy2viOzyzvbF97xKCHodZ3PlYfQeqNzzTGMFhM2twiNtRtMza
	d6D6i2DqfXte0B6PtnZ6jSCo1bo1vIiBbTzJmqiGHlmFHGyZVRnww1eq2PtJgxfI
	uYVlATVhT5O2sXUOouTwdB1OA7lUe6xoezNL0pOXg+aoxt3D0aLohZ5mM7JwMdvQ
	D8LmRIrYi475XEUKUbqlET8Adr0JtmcCAG2ocy06SZq23VzimPjrVITZnbOpA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jmju63fue-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:31:43 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::600c) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:31:43 +0000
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
Subject: [PATCH iproute2-next v3 0/3] tc: add the psp action and flower psp matches
Date: Thu, 17 Dec 2026 15:31:32 -0800
Message-ID: <20261217-tc-psp-v3-0-toddfreed@meta.com>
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
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: 9wymb1lA129_8yDUsoiQMWZW9RgyyABD
X-Authority-Analysis: v=2.4 cv=PdxqFShd c=1 sm=1 tr=0 ts=6b2470df cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_78whYxrdx1mplLwxq1U:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=qSwjG2usFORbG03qJc4A:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX5e4ewWcF0DPF
 b5SO9awmpY3pw0VOkN8bNdjJtQEEUSlh9sWcHQ460QZapn+70/iioQacb6tNOnDvVw/jlg1GZ5d
 ArQBLhImC3huLA/mosKyt5p4QNzzU/I=
X-Proofpoint-GUID: 9wymb1lA129_8yDUsoiQMWZW9RgyyABD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX16L3nKE0wkCX
 MtiLUe+5WYrzSVKwbfw7xE4od1Sq4wJWaxJKIDLwxbI7wInLaIm3biAg/yRSQzqCPAw5xHFSznZ
 0SphxvF+8EUO09VoMoY3NO2OYIsrJVSzvg062L6eYpUpFC1LSojNygGSbA73GjTxBvStiUoNmYg
 ayMB4FhsH/ylsdm/tkAOrXW9knyH/KR2eg/7yC3SmSPIeLkKlUR/V87/se5iZueGUAfJrZy0pNe
 JIOh+7wQLkb+WxQ9Sxsgd6VVXapCC1+DAcQTM2A3iD6zqA7cj0PgNaPWGXcZU/yXJ8hSc59YgZ3
 7dqvH+Avs5b7eqqI+7HqjQVOXEdfAbVAkLtr6OBqKSvBKXtTS8JpBzSeT38m25BgxETe1rLTHlo
 p8U4Hp3haFvul2OJEkFPqbBbeexGNJZmlULCfHLRIOkOgsJ1M/oxVa9vYkO7FyJmGL/jvR0Y1ta
 Msr/lCwD5vtkor7rWXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

This adds tc support for PSP tunnel mode, from the net-next series:

  https://lore.kernel.org/netdev/20261217-psp-sockless-v5-0-toddfreed@meta.com/

 - The psp action: give a packet a PSP Tx association and the outer
   addresses of the tunnel, for a driver to offload with the redirect to
   the PSP tunnel device as one encapsulation (encap, offload only), or
   remove the PSP Rx state of a packet which a PSP device decrypted
   (decap, offload only too: in software it drops the packet).
 - Flower matches on that Rx state: psp_spi, psp_ver and psp_dev.

The selftests in the kernel series use them: tc-testing psp.json,
drivers/net psp.py and drivers/net/hw psp_tunnel.py.

The kernel series isn't merged yet. Patch 1 copies its uapi headers, so
that this builds and can be tested with it; it can be replaced by the
regular header sync once the kernel series is merged. Please apply this
series only after the kernel series is merged into net-next.

Testing: with the kernel series, tc-testing psp.json (20 tests) and
drivers/net psp.py (67 tests) pass on netdevsim, and
drivers/net/hw/psp_tunnel.py passes between two ConnectX-7 in switchdev
mode, with IPv6 and IPv4 outer headers.

Changes in v3:
 - psp action: tunnel mode. encap takes the outer addresses (dst_ip,
   src_ip, tos, ttl), like tunnel_key set, and requires skip_sw; the
   kernel series moved from PSP-in-transport to a PSP tunnel device.
 - tc-psp(8): tunnel mode examples, and a catch-all
   drop with psp_spi 0/0, and how to see what it drops (skip_hw).
 - Rebased on iproute2-next.

Changes in v2 (Stephen):
 - psp action: match keywords with strcmp() instead of matches().
 - psp action: reject "decap assoc", and a repeated "assoc".
 - psp action: print psp_action as a string in JSON for any value, and
   only when the kernel reports it.
 - psp action: list "jump" in CONTROL, in the usage and the man page.
 - psp action: check "encap" and "assoc" also with "index", and list the
   bare "index INDEX" form, which references an existing action.
 - flower: parse psp_ver and psp_dev as decimal.

v2: https://lore.kernel.org/netdev/20261112192426.397604-1-toddfreed@meta.com
v1: https://lore.kernel.org/netdev/20261112001512.3598626-1-toddfreed@meta.com

Todd Freed (3):
  uapi: add the tc psp action and flower psp keys
  tc: add the psp action
  tc: flower: add matches psp_spi, psp_ver and psp_dev

 include/uapi/linux/pkt_cls.h       |   6 +
 include/uapi/linux/tc_act/tc_psp.h |  34 ++++
 man/man8/tc-flower.8               |  29 ++++
 man/man8/tc-psp.8                  | 166 +++++++++++++++++++
 tc/Makefile                        |   1 +
 tc/f_flower.c                      |  71 ++++++++
 tc/m_psp.c                         | 252 +++++++++++++++++++++++++++++
 7 files changed, 559 insertions(+)
 create mode 100644 include/uapi/linux/tc_act/tc_psp.h
 create mode 100644 man/man8/tc-psp.8
 create mode 100644 tc/m_psp.c


base-commit: 69369c5c2f627718637aa0af5f3bf4501860194e
--
2.53.1-Meta

