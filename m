Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248325;
	b=4z8pxTw3YX2Yt87vwsqJ1FbSl33LpuCzkdDJAdAPWAWhs+TSRPj/tvzr6WsJ8AqYZWPv
	 qm84O+BMkAjqy0cNDnWjn6EmzxOATdD17Bje6y8rPitxAyNN/Zd7gVupc1TKuW4t8s8TE
	 xAlsRZC4h+2KZKG3lMrW/CUQ5tYkJUrL5SRmLCAp/dOWnj9QQdZqTeZf6FXcRpoOfIhqB
	 GWz4bfqpS3fk0D8qBrcZqJrKOAPvabYhYr93Fagg0NqUy+ez29GfbkaT0OrlRZKPFD43R
	 sDH43aZsF9yVBn/nVZBbjrZmQYAad+QygWs41ZY+CNjOf7tCGiXJRvTeq4alp2CmrQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248325;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r0BlYbQd8aVQFfwM+DeFfSj5ejrfxZp/A3OpbelldJ4=;
	b=dbXG568cFP341yEFQ/UVP1EvqIgrbp69Yl/BOlYmmrQWWtvygXyVLSn02V73DainGV7J
	 b5lhE9fPeMWyFiYhmuHkXbYkZQTDX05WlJCAk4iAlRzkLpe3FUn1fVLk0X0NBt4aO5a7u
	 JcZPHYfWIVZupE21LrrL0UUmZ/izT3RVH5WXSts+Qggx9nvVA3Yv/F0ln31AJEvyq7qPY
	 1ERjgoHzrVit71CH8Gz6lV195Xynf2oe7srzzm38z2GWbFxt6VI/DQHh9CfPdV5mDsSxU
	 YrRLv4nYX7gvt1drgpuv//foEPFDQqmYWUQkbXqOiHw0csRboFTnfwJuEjy+K33rghA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lmmkrxU9;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236F6606A33C;
	Wed,  2 Dec 2026 21:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236F6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lmmkrxU9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248325; x=1827784325;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=r0BlYbQd8aVQFfwM+DeFfSj5ejrfxZp/A3OpbelldJ4=;
  b=lmmkrxU9ma1a2KpVPktBJ1eSX5zaQIjl1oChRTpTO1MhqiOgdFLzScc5
   9GOeKgyJejtEqOSTGh9hv+ik1FyxjSHOwPrTvVevbkfVx8rQf6VjBaCz1
   1slwNWQpsa2C+rV2hPvZJT4tQ6bCf1yBzylVuZuHKMQYM4+URWb4goRbh
   unkCGE6oG2DlQ3YiDJ99DN5UAhiECmambslMvB3rq6zJfka9AuE/eiMiY
   s47O7LDWKey7z4L7TZXhA/Yl8x6vjnFn4OP3cSTRzBCnsjl8tSV59OKiB
   SsxO1LLEVemnLu+lD6jdm9yi5Zak5rFPcZhdcqZgM7nXJMhs/BQxURI4Q
   g==;
X-CSE-ConnectionGUID: 0+EE6/8sSRiPIhfnVlrrFQ==
X-CSE-MsgGUID: Xc6hJpuPSBO4acipQXbcZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5075550"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5075550"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:52:05 -0800
X-CSE-ConnectionGUID: Fkz9fzRfRq+GJ4FkJw8GLg==
X-CSE-MsgGUID: 8Qm9r+J9TcGSvpoYC2OVAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13449920"
Received: from chang-linux-3.sc.intel.com (HELO chang-linux-3) ([172.25.66.174])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 13:52:05 -0800
From: "Chang S. Bae" <chang.seok.bae@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: x86@kernel.org,
	tglx@linutronix.de,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	shuah@kernel.org,
	chang.seok.bae@intel.com
Subject: [PATCH v2 3/6] selftests/x86/xstate: Validate XSTATE_BV in ptrace test
Date: Wed,  2 Dec 2026 21:24:25 +0000
Message-ID: <20261202212428.1341014-4-chang.seok.bae@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202212428.1341014-1-chang.seok.bae@intel.com>
References: <20261202212428.1341014-1-chang.seok.bae@intel.com>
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

The ptrace test does not currently validate XSTATE_BV in the XSAVE
header. Add a check for it.

Depending on the CPU's init-state tracking, the bit may remain set even
when the component is in its init state. So only require the bit to be
set when the expected state has it set.

Signed-off-by: Chang S. Bae <chang.seok.bae@intel.com>
---
V1 -> V2: Relax the test to be aware of the XSAVE legacy behavior
---
 tools/testing/selftests/x86/xstate.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/testing/selftests/x86/xstate.c b/tools/testing/selftests/x86/xstate.c
index 35375057e1b44..61cb3327fc4f4 100644
--- a/tools/testing/selftests/x86/xstate.c
+++ b/tools/testing/selftests/x86/xstate.c
@@ -62,6 +62,7 @@ static inline void load_init_xstate(struct xstate_info *xstate, struct xsave_buf
 
 static inline void copy_xstate(struct xsave_buffer *xbuf_dst, struct xsave_buffer *xbuf_src)
 {
+	memcpy(xbuf_dst->header, xbuf_src->header, XSAVE_HDR_SIZE);
 	memcpy(&xbuf_dst->bytes[xstate.xbuf_offset],
 	       &xbuf_src->bytes[xstate.xbuf_offset],
 	       xstate.size);
@@ -277,6 +278,18 @@ static bool validate_ptracer_xstate(pid_t target, struct iovec iov,
 		failed++;
 	}
 
+	/*
+	 * Depending on the CPU init-state tracking, XSTATE_BV may remain set
+	 * even when a component is in init state. So, only check the bit is set
+	 * when the expected state is non-init.
+	 */
+	if (!(xstate.mask & get_xstatebv(xbuf)) && (xstate.mask & get_xstatebv(expected))) {
+		printf("#\tnot ok\tXSTATE_BV\n");
+		failed++;
+	} else {
+		printf("#\tok\tXSTATE_BV\n");
+	}
+
 	if (validate_xstate_same(xbuf, expected)) {
 		printf("#\tok\txstate area\n");
 	} else {
-- 
2.53.0

