Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550315;
	b=JP8WRMINe2k54ZfuxFdG691eUr3U28/Z5rIye9a56S9YygVDTgfDLxajtTixLGYx4ju9
	 g00Va01GfnsDYw4oJa9zxZl9kIq3LevAy2j9Vju+j1oVpDm4aUAo3OOCLifBliI9FJ0XO
	 uzC6I1pXgPr2Bqhnsu9cl+xzfDn/vjMB0v/wSO1gNRiqnlJ3XW+q4qkmOhOvSar7zywNv
	 erm5v+HQxnDb8YGN8wGFy12gSblM3Gn23J9mBopahlP4Moa5Cw1TF+5XKvCjb1VCc/LM0
	 ZymKNJrJwOBZuRta6ywoYQHYT1dRQFcWwl2rI/ntI1XFOzXoF4t1rvyMuqZ4obS9EIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=CTLuR1+BCqD5BHi/4Gk7KoLFv5ofjdPY5mxromC8X1A=;
	b=CFAhz7JqD6FJqp2IpmKbLb4brl8hKH8FutwNhcjTYXq81hxeCtILQr4Tk/wiY21rjeNS
	 Y2yvnK18Bn8p7SXuM3IKFm1P7fX6vpnyomeGw8dKhx5j3KyAI6U65oAdBg+Dh6xbe7R71
	 b2CYyWXKM3tVP4/Qu9NHOAIkExCbVI8V2HKKV5gWA2AZjswo32P7jARVep/BHqokzqzcO
	 UjoKV/pGITBVr+maKVSKpIM/+xElfjLlUKKPCdAfpneuCU955qaI+C8LvsdVXCrXwQ051
	 C7Hay+ggnX53oHfAekKk6z09f0A8IK+ciz0EoCT+Nq9VxHDTKa6s0uqO4D+PV6inXXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FGQq5BD8;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAD5606A32C;
	Thu, 17 Dec 2026 23:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DAD5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FGQq5BD8
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMhIJ1304906;
	Thu, 17 Dec 2026 15:31:50 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=CTLuR1+BCqD5BHi/4Gk7KoLFv5ofjdPY5mxro
	mC8X1A=; b=FGQq5BD86fVuqbhXSp0PPYFipJ6UOIycgHMzgjklY20wNHnUsH6LT
	qDQK2pty+Q07e4mGj4hb0+mHAhPksecnHF+QrS/sncf/tM3gUzeeyWzfx8TBhKP6
	IdC2HGTPVPR9JvRUcSYYsCgcvAQEeWAxjMuu1fvkiHhmO0Sc1wFCB36vkHFSZrVf
	D1adZIdISBVOMDMVAJU9mRs65euwWv4vWhNLE/mMm4P//ErVQE33ekwIjnAt5kK4
	za8qEFRXJYTVtygHtV9X8f0JOWCqbJ0epU0owMolFlLIfGwOmHT1eRsDpAnBXY9r
	S1cns1MI+PtwspimMhnLY7AWb1fJ5VH2A==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmad06300-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:31:50 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::3696) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:31:48 +0000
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
Subject: [PATCH iproute2-next v3 1/3] uapi: add the tc psp action and flower psp keys
Date: Thu, 17 Dec 2026 15:31:33 -0800
Message-ID: <20261217233143.3003900-1-toddfreed@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX39xrjyr5xv+E
 zUpA3s71NoyGtZHlIzCXWasSPUY91riGylb57WON9kTkeUw8OQW5Dno03IJO0S+wBnGA8+ESCxL
 PWN35B0Mmeq0nXDEE/0BdvSDJVkrQ45KpJyJgQ9GxXShrSGZgTC58+vcZkW2u1rncd2BlJgxy0G
 tE2WblKiymIek/TTFb1M+EPZl5lShhY2SVTvSoDzFGtCmNq7U6tliSX0GzQCumE0ZTVmEIN4270
 WOoAJLJJ4Dw2wf2fDr4iuiRJqPV3Oq0OQc7PZq4jkoGPU9c/USVvAGsOAfV5SZ1uNAHeTSAgrc5
 1yfMYuIoOiOOs6cnqk5xVvaqOOcpI0Mn1hU2+LaDr3dks9doojhekdLcoWNWfFM6FX/B+f56KYh
 sKDiHMfrJ+rLYnlqU9vgmxcTcEOe8vvxoh1uje523gqoPSskMkh1QgIgISI20DBPxpY+gHmCKot
 IL/EEd3mz8x7yOJPvrw==
X-Proofpoint-ORIG-GUID: yqj8XgR6Hcsqdt_dvSgPU-PS0Ao-jTWu
X-Authority-Analysis: v=2.4 cv=dt5OmFg4 c=1 sm=1 tr=0 ts=6b2470e6 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=JnKecZnUtZousrUlYMGU:22 a=VabnemYjAAAA:8 a=u7eARCNrDvlbhRD_tKMA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: yqj8XgR6Hcsqdt_dvSgPU-PS0Ao-jTWu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5MyBTYWx0ZWRfX2tA8Rz0h16xb
 2RukD8tVsSj4YSfZcgGgHmyiBYM6eqRV3P7RBCHvXL51SzlUb7E3puyRXnnvMC2xjGOkyzVWfqJ
 9uHEsdrJIjSQhkpVIpnMH268LHfbepc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

Add the tc psp action (TCA_ID_PSP, tc_act/tc_psp.h) and the flower psp
matches (TCA_FLOWER_KEY_PSP_SPI, _SPI_MASK, _VERSION, _DEV) from the
net-next series "psp: socket-less associations and tunnel mode", which
isn't merged yet. The following tc patches use them.

To be replaced by the regular header sync once that series is merged.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 include/uapi/linux/pkt_cls.h       |  6 ++++++
 include/uapi/linux/tc_act/tc_psp.h | 34 ++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 include/uapi/linux/tc_act/tc_psp.h

diff --git a/include/uapi/linux/pkt_cls.h b/include/uapi/linux/pkt_cls.h
index 3c24e8e2880b..b98d9aaebc31 100644
--- a/include/uapi/linux/pkt_cls.h
+++ b/include/uapi/linux/pkt_cls.h
@@ -139,6 +139,7 @@ enum tca_id {
 	TCA_ID_MPLS,
 	TCA_ID_CT,
 	TCA_ID_GATE,
+	TCA_ID_PSP,
 	/* other actions go here */
 	__TCA_ID_MAX = 255
 };
@@ -560,6 +561,11 @@ enum {
 	TCA_FLOWER_KEY_ENC_FLAGS,	/* be32 */
 	TCA_FLOWER_KEY_ENC_FLAGS_MASK,	/* be32 */
 
+	TCA_FLOWER_KEY_PSP_SPI,		/* be32 */
+	TCA_FLOWER_KEY_PSP_SPI_MASK,	/* be32 */
+	TCA_FLOWER_KEY_PSP_VERSION,	/* u8, enum psp_version */
+	TCA_FLOWER_KEY_PSP_DEV,		/* u32, PSP device ID */
+
 	__TCA_FLOWER_MAX,
 };
 
diff --git a/include/uapi/linux/tc_act/tc_psp.h b/include/uapi/linux/tc_act/tc_psp.h
new file mode 100644
index 000000000000..b6378d27d1f6
--- /dev/null
+++ b/include/uapi/linux/tc_act/tc_psp.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#ifndef __LINUX_TC_PSP_H
+#define __LINUX_TC_PSP_H
+
+#include <linux/pkt_cls.h>
+
+#define TCA_PSP_ACT_ENCAP	1	/* PSP tunnel metadata, offload only */
+#define TCA_PSP_ACT_DECAP	2	/* drop PSP Rx state, offload only */
+
+struct tc_psp {
+	tc_gen;
+};
+
+enum {
+	TCA_PSP_UNSPEC,
+	TCA_PSP_TM,
+	TCA_PSP_PARMS,
+	TCA_PSP_PAD,
+	TCA_PSP_ACTION,		/* u32, TCA_PSP_ACT_* */
+	TCA_PSP_ASSOC_ID,	/* u32, encap only: Tx association ID from
+				 * the PSP netlink family (assoc-add)
+				 */
+	TCA_PSP_ENC_IPV4_SRC,	/* be32, encap only: outer header */
+	TCA_PSP_ENC_IPV4_DST,	/* be32 */
+	TCA_PSP_ENC_IPV6_SRC,	/* struct in6_addr */
+	TCA_PSP_ENC_IPV6_DST,	/* struct in6_addr */
+	TCA_PSP_ENC_TOS,	/* u8 */
+	TCA_PSP_ENC_TTL,	/* u8, 0: the route's hop limit */
+	__TCA_PSP_MAX,
+};
+
+#define TCA_PSP_MAX (__TCA_PSP_MAX - 1)
+
+#endif
-- 
2.53.1-Meta

