Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796429728;
	b=cq7xMZ1neV+nMl3V3hibe9tcPXoU6wcw9qzWcH9uMXHDnjOTxeK0uqPm8EpUSQLc+VhV
	 iZ+Gwb8fFTHwq2Q0ehNpqCcPJR5l+fXRYoWa5xPBQBLNvEB8gPk8YwHoDdCvDFt6yqMoc
	 Bv9ou9sKMa76kwALOfbu369Df93wxBYv1I7Q5QFfSMfi43nQr5x33MJ4+sk6Puxl1/V7V
	 yElMoQXrNOj6X167Np+vHJ3eu9JCBgK9VcTVbPDJypMJ68kDM18u2DE1cBBatsROl+2bB
	 QR5v8GFGVr3Er9vgtYP3Bj3k6AoEKOgz/c+710W3kf1kYyW7i9GxnTSzK6hCRbN1CUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429728;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=W+i5hq7YqPfacet7lStE1dA1h3VNY6My9qWE5O8+mZI=;
	b=GYP97TjMuxjL3vPs+bm9WKzYXqOd6BHAFw06SQCPeGjDImTOwkS8iLyLfjdQt8ACg+Pn
	 b9V4eRqJv+2NhFg41Yi4aSGlHRPRjVNw8Jv7VithvhGeaNQihjea/nOJMG4ka1LUzl7ul
	 xQNl31QOnIGNIoJDAoW7XNMtgYc8Ip7C8nAYb/joWIwllEmam47JCKv04WkDnlpGucqbu
	 r0uwhkvGvNAgFv0Lkxotb1A2mK1YbnwbduOeKbQDLzpjZSVxnCWIkUFb6fcWc8FrIPB3C
	 4xOx+a9yMCFNYmDWEjjd0IOiJoJqjjoFIhT7dvU4ZkEDzKRLdh11rPe44gzvIhDS3Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fn188Psm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DDA606A33D;
	Sat,  5 Dec 2026 00:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fn188Psm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B091F0092B;
	Sat,  5 Dec 2026 00:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796429727;
	bh=W+i5hq7YqPfacet7lStE1dA1h3VNY6My9qWE5O8+mZI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fn188Psm0jN0WCuLxrgmMBGMTIYSCG3C5K2kpG99lDZKqtibwDacStLHFbNASess1
	 ejR84IScvMBJnjublILxY9rGdSa0/bdY3ZKI7gBIX1u61dMIdxuL4BfRTwTWq4ccbr
	 rdGVwPHiSybseAdnHnaNXyBuAFH9UqaLOs3MROXeMgxzm2UDTmDRYk/le13zo0RdcB
	 UZtZEK59a0nLhQR5401XqebIv5WFuGcz2oIHGkwx3oZOh8MFB1tB5mGqVPAXctwr1a
	 FgqSMYY2SFl4jsrsLuYZK75EecyYtXAil3eho98T1n4kmJUxJ7MZhPU1gsSksdRTVZ
	 NWvy/+XBPC+eg==
Subject: Re: [PATCH net-next 02/11] selftests: drv-net: Add tc-flower police
 offload test
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 05 Dec 2026 00:15:26 +0000
Message-ID: <179642972663.3146.1222082150341049304@kernel.org>
In-Reply-To: <20261204000521.3396802-3-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-3-mohsin.bashr@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The authorship trailers contradict the From: line.

--

selftests: drv-net: Add tc-flower police offload test

This commit adds tc_flower_police.py, a test for tc flower police
offload. The first case checks that a skip_sw rule is reported as in_hw
and a skip_hw rule is not. The rules match on a destination IPv6
address taken from LOCAL_PREFIX_V6. The commit also adds
CONFIG_NET_ACT_POLICE and CONFIG_NET_CLS_FLOWER to the config.

> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>

[Severity: Low]
Do these trailers match the From: line? The author is Mohsin Bashir,
but Jakub's Signed-off-by: comes before the author's, and there is no
Co-developed-by: tag.

Documentation/process/submitting-patches.rst says:

  Since Co-developed-by: denotes authorship, every Co-developed-by: must
  be immediately followed by a Signed-off-by: of the associated
  co-author.  Standard sign-off procedure applies, i.e. the ordering of
  Signed-off-by: tags should reflect the chronological history of the
  patch

If Jakub wrote the patch, should the From: be his? If he co-wrote it,
is a "Co-developed-by: Jakub Kicinski <kuba@kernel.org>" line missing
just before his Signed-off-by:?

The same trailers appear on all 11 patches in the series, from
"selftests: drv-net: Iperf3Runner: Support UDP and server side results"
through "selftests: drv-net: tc_flower_police: Test policing with RSS
contexts".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204000521.3396802-1-mohsin.bashr%40gmail.com
