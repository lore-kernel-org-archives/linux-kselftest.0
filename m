Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954031;
	b=b1c5X55zCHb6LNaVU/ZHj+rRc65DU49pZ4EQDYgE+MPekon+opMbiHQwkwjUoSJkATHI
	 ICPtndsfplvEoz+1XueUdjeCi0xb38wq1j2ezRAvT6JLK5oLZt0iTG4+uJO9YNEMjeGKI
	 sTEAsYPaCGDvXmLCeRZ720xA5O77nPM1iMa3EhHUZm5xpK6ju6esllfzltfojqtAvEGXe
	 xzSX5qRSapH7pJVQGCVBJvhqD50CQUePyrZ4OJTqCXJJc2MWFueOURJDHp1dScmlMOizH
	 Uys1ZdRYpv2bmCHRydrmoQ2hdHHiSKfe37ad95GNyzHlIyxYmQt3n/fpEoc3bsQO3hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V+x1Kvw7eP5aDUFMkhaLUJQ5wgmZVc5D+gsF5ltuZiI=;
	b=sDdnvL/852VNs03m4X2zAoW1KL1hbgLtUvY60diTupNoXuyl7L4UpxrOmqTP9Jpg9Bmp
	 6+sWGgpL29L6O6plheMF8BYqQukTjsJFbILwvjtTiKZecayRbrNbC00wTm5Jm5Z6VFN1e
	 WT4vSrDa2dvXySHu/AsZidg+GrfQCwY+k/sbp8doaNBX5/raJH3VAXLlax6f1rieVg+aY
	 /Kst1wZC0KSmhJMLTM8INcEKteH13CLJUTlP6HBDY+8PWQoeun1kOJCtfwrpaBGALGHKs
	 EGVSs5RI+AHSQb4fivngao1+0pUnbYMNuoAqaoanD4Tqs2UdMBjAIqRRNB69EOYmhGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Fr417qCB;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058B9606A697
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 12:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058B9606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Fr417qCB
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c51d016c75dso367009666b.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 04:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795954020; x=1796558820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V+x1Kvw7eP5aDUFMkhaLUJQ5wgmZVc5D+gsF5ltuZiI=;
        b=Fr417qCBCGQNu5f+5PffW8Q+2I0qsXPidzKafL3PJsRx4gy1rLDVkdX9dY7yhV/xi0
         PqauOp0kuZxVtLa6/WD6PR5LSQ81qOwQjRHh3STtUyQo3oFq0pSlJZypKJEqwTnB54FF
         EaPjEsxGaM+bAz4Rg9q8IVdDRZ+dJqkr6NFabvgOQAAGVDfyCkSrNY3P8vfa2XZsvCAM
         qAESKCmdaDAQ/5wMrbRA2QjjM0MtHQuAT9AVG+okJ2aMD5uK0xddDxHl099f2nYAd61j
         pT0EEl6mCdmCJpRMcycFLVX+dUKemCc+sg3Bjstogwzsq188n7CON87AAmv5XWsQOmT/
         64BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954020; x=1796558820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+x1Kvw7eP5aDUFMkhaLUJQ5wgmZVc5D+gsF5ltuZiI=;
        b=O3BWB1e8xgqJrWpc7k4iZOdDSsEIWNoaM57uhBF8NngRyM/LztUtAH5KuxYfiRxhAW
         zDbzfeB1VOwGlqs5dyhe0vxCMT7lcxYHgKRDPfHgYwAxNNN0HltV5bT9P0PdnmyPMobx
         1UEVlaycLmwFiQpU0Prr7JItalH2HFDaWeWULBHCyl7tJaiiVQysJ21WHPvd9uvHrLBL
         PUCIE7eSXLPvTs2DJRGVWRSI+9DgCcAdwdAaszPFtRU/X5CLeql4p3k4eslqp3jFcSWx
         wJmmR5ZO/6IDbldE4pv0Sg6B7WvaQrnFscf7dEkeI03iBKRDAgbRau/oAlUXt/i6UNL5
         7R0A==
X-Forwarded-Encrypted: i=1; AL+hErGli6wdEuj/obPs28wamMFGf8robYmuSwVdXZM2D7ASOVQUo+7v5mY31jxcqnCKGYEUpi2MUuQMA1sdy8WcKrQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ldSPuKCC4E0YcaltUFhaEe/sYWo8gEa/FuL8nyiP0cD6pHqw0
	k0IVGHSEU0cf1Ewhf1npSJnw7SdQoiNwr6eovvzGRPTOEP0IiuzIyzZGB2qMWlAMmQ==
X-Gm-Gg: AZFdTZcvF/3INFIedMbP/0BLKbzlJrUERxP/zOdjZYUL8mOF8xJ/SaL/bwX8Lnn1B4l
	ACBJvkN7zHMBTunerNqTthzXORPxl2a+Y1j3jiW2jFRDXheQ+tLbQiZf/3DdtX6ngaVZdUanCwH
	2i3LjKhicPlJkyphZthlKLFnzaYWis1YYT73STVBKnTg9X8oSB6nikMSSQMIHr/1Nrkr0S4NjvM
	nox2yBUCdUkE9bqbBpZHdLqoq9bHvny2+4jBiOTRvOeuCl+BtDwdGbUjlUg9EVat6KfOWJ0u9t5
	NptOqiw0TaHHUIIt8zbiMS5pkSzjV7wlKUDpg/Y5/8WzQAZYU0AKc17ZYlU8g1j0RAt+dEiuHy3
	SqWS0/4mhCciMSPCP0j3kaqXdJw16xzqQmBOatCSnqtU/9w5RJTJFMxqiIC8AKtvn+NYM7QojfK
	9NnJSQjS/zlejsPfE8jbc+BuESyfAmHMAH8M1A4k1uxftA4pPvjNE/lFeIl40DCx1aJGpjgDrIX
	FeiO8Rd8w7frU61hQPJcXofz6sdpoVitjHxytX6V2PJKY43mEYXWZn6YtBiSnwEShrWsblXn9Kd
	qjDQLiYriH1dypB3IsoZkPjRMBcrfSxCjWqaAvBI+cHqwkRr5qLjPAunEW/5JlydhCSaXZ8G8l2
	2H33kdu5bgoJwJZc593in16Z0HZ7q6HNxNQt1+7AWKunK3p+hFx/9/VGv5rUHONwxIvF7x5KYS9
	RBTjC+S0MjU9r6JyrcRr0CnnK2Uw5Hcmzf+pZ7fM4GzIxi7+hug/3x+369peiqkx74MYCEKMYfC
	YJXZV//IjFiQwzdkqiNk3vfx0+LG+nzsJBxnSGJshalNTS/52ce9VHN4Aq80jdFB/mSEgh8UcE4
	6iaqkFnJZxRKrBePCWLeXY94DxkU9Y28Kmr7jxMuYbm2Ix8EfJjCQPPGyrCld4UB
X-Received: by 2002:a17:906:6992:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c513ab00b56mr1805951666b.39.1795954019980;
        Sun, 29 Nov 2026 04:06:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff7aa.dip0.t-ipconnect.de. [84.175.247.170])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad026a4sm1071426566b.2.2026.11.29.04.06.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:06:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next 0/2] net: offload the flows an ingress shaper on ifb hands back
Date: Sun, 29 Nov 2026 13:07:01 +0100
Message-ID: <20261129120703.708338-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Hi Pablo,

I know my flowtable series that keeps tc on the path of offloaded flows
has to wait behind the ones you have under review. I am sending this one
change from it ahead, because of a lot of feedback from OpenWrt users: many
report that offloading no longer works once SQM shapes their download. It
is independent of the series under review and applies to nf-next on its
own. If you prefer to keep it in the queue, I am happy to hold it.

sqm-scripts shapes the download with a tc ingress redirect to ifb. ifb
hands the packets back with tc_skip_classify set, which skips the
netfilter ingress hook too, so the flowtable never sees them and that
direction of every offloaded flow takes the classic path.

Patch 1 runs only the flowtables of the device's ingress hook on what ifb
hands back; the base chains still do not see it, so nft "fwd to ifb"
from a netdev chain does not loop. Patch 2 adds the nft_flowtable.sh
cases: an ifb shaper on veth1 (offload in both directions, ifb0 sees the
whole transfer, a netdev base chain sees none of it, IPv4 and IPv6) and
nft "fwd to ifb0" from a netdev base chain.

Tested in an x86_64 KVM guest on nf-next. nft_flowtable.sh passes all 68
checks in three runs, and in one run on a KASAN and lockdep kernel
without a report. Without patch 1, 4 checks fail in each of three runs:
the forward chain carries 2112016 to 2126392 bytes of the 2097152 byte
redirected direction. With the whole ingress hook run on the hand-back
in place of patch 1, the fwd case loops: ifb0 sent 8127783044 bytes for
the 2097152 byte file and the transfer failed (one run). No struct
changes.

On OpenWrt, this patch is in PR #26305 [1] together with the tc change
mentioned above, which a shaper on a PPPoE or VLAN device also needs.
There, on a Xiaomi AX3600 with PPPoE over VLAN and sqm-scripts' CAKE at
280 Mbit/s, the download ran at 268.9 Mbit/s with 16 of 16 flows
offloaded and 28.3 % router CPU, against 269.2 Mbit/s and 38.5 % with
offloading off (one run each).

I used Claude (Anthropic) to help write these patches.

[1] https://github.com/openwrt/openwrt/pull/26305

Julius Bairaktaris (2):
  net: pass the packets ifb hands back to the ingress flowtables
  selftests: netfilter: nft_flowtable.sh: shape the ingress through ifb

 drivers/net/ifb.c                             |   4 +-
 include/linux/netfilter_netdev.h              |  39 +++++
 net/core/dev.c                                |  25 ++-
 tools/testing/selftests/net/netfilter/config  |   5 +
 .../selftests/net/netfilter/nft_flowtable.sh  | 159 ++++++++++++++++++
 5 files changed, 230 insertions(+), 2 deletions(-)


base-commit: 994089a3fa3882f27f4bed9fc5815ee7df502e88
-- 
2.53.0

