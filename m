Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934659;
	b=GrwXorC2g/PpGhtAPZHiCCVsOX74nSDJn4H6GhAC/Kj3r/QeM9IZ8W1cPdvfKUbrCOOj
	 KUOUjEmSPtqCpCXkDT4ileOYU0U9wSJPYI+gJTbJ5J7oXNK3PoZPuH88w4K5KZaAfDdQC
	 YQWEhZ7RXCwzorag5NmZdIyu9EjBS5xEI32apxuNsKdobGb9KMC/PWtil60HVFALINU9K
	 dRgBrNrEJWtOs4FTthK7pLnFY7SWgbpuW/4uW5xWUgfMy7mVYaOjPBW7Uy7g5plJ1xNPM
	 z1oNC5dzJbO2nODbFJNjMnkwK3UwtvKlCUVDfZGm6BiVruwb+wJ5Ng4fEeMr8mcmfGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j2LIE6H5yORLEMlSs7lbJ+TuTnHjpDhge84SSmdPOUc=;
	b=dYkrnEAUdjskgR0rQVlMB/tOrNww314r6D3+IajqVbSeU+jOBMn5Y1ZmTJWoeNbKQhpY
	 oXuYAjJV8ykOoiSwVep1LyH8RjTzL6BYYjXsxsMYzgmbg0ymj7JYCEx6eUYXAsizRfORs
	 +8aq67kEWQTX1Ajy1IephPf8FOjKUjgtj08kg/+n0d2eERQBgbLD/eeFcJLrMYn29TrXa
	 MUQ0aBWfogQRPpbxiLO1Wx8C825JTpkqVPP81HZG5XSIDGBpuwLaK2dgFJMJRSoPoIJLJ
	 LXwKU6PsBin7fME5wsoiSYdRJfHeg2uJwEgDkJrOXwIdskiCpgP4RtUI8PEtdREPbtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=OXQG11v3;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F44F606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F44F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=OXQG11v3
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso156083a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934657; x=1797539457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j2LIE6H5yORLEMlSs7lbJ+TuTnHjpDhge84SSmdPOUc=;
        b=OXQG11v3jVON4J2s/mqxlIx/Mn8ne15xlISBXRcCPcCOoujFcK3nrwJw65HFQUVvBu
         NXmu7/bKe0gSoKQsOzFTQPGe3aMXytWc7LoSo+ofxIv8e6K5wYlvq9UQJa22PEmqHCwJ
         7HkuqUpF2YLViV+fo7g1EX+QrbBZqO6N+QgyQ4bX+gYolnuxprcUozkzDc6/1f8K9g59
         rnnllSoNeWCtqammmtphNm8m2aRPXtq66fZyoYV5f0C/XvNeX1h6KxVo4fSaYmQKO1MZ
         b5pAxEHXotLwN8pdEul0yLWiOtoq1/vw1i1BzILUAwCYc67ub+c08yhqgVFKYZho/NpX
         arwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934657; x=1797539457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j2LIE6H5yORLEMlSs7lbJ+TuTnHjpDhge84SSmdPOUc=;
        b=HIbDHl3m3kFtbubOqj8qXWfw/OKWWTlS4SCEqa4j/p18VsFMAXwFoyQytlGRf3Tnqj
         n9HhQQkeuQGygFB9lSkYG3N1x/Hjf0X2fvU7cje+Zo4op8WzgAUNWsPJ4wDZOWoiiLEx
         /xabF0P3QGjmYUdpRYH7QHrUEbcdma7pz3DOPLWwjY1iGpojr+tRJzbAGfRORC7PeaTE
         0NZcP9/l+DAmZ7YxRbUpcB4uwQEgOdmf0DUbL9yEFCSz3IyEG5eITeD7qbMacYpvI5Vv
         xrXchXIoDpy8EwGi1Cdc/jZW+l8wqnth7FQJgN8Qe6d4tbKF01Wsb58fKCn5XeUVk46b
         lBOA==
X-Forwarded-Encrypted: i=1; AL+hErHXsCsxQA45M5g6psOapU+xL58VuOjYqc0FTsy/lGJPqQDLWCga8Z4bXYzlPcJoimlVns0LGs8iVc0JVxtLGPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYSaebUTjzLMift83CIXURQsgS/vMd45Xh0LBwDHeUW6d8tAVR
	mugp0/qO8Taif3dvXUnWpSnGHxhs20UciFzyFAl/sEeOc4VA2EAn1fHfoMuu4wzL2M4=
X-Gm-Gg: AZFdTZcq91UHw0Qhy3mPEh9zuXrFbwjucML0meCFBjxMoAXUXhPYgEOMANW3D6rGrBR
	ADYYH9EXuuI4j0m2rzCCJI+yanPcbvY+zys9YMomdnpM/QSpLR3SMCCWNmCxzS7UPEy+751v4vP
	Hu5utmCpdY+ykbpyve882GUhDRT2P5+904EBE7B5KFufGM1316SiZQNjtbgwCyEaYO1Pqqfj+ix
	bY+EbX24PP849hWyKOrsz9zCSidEmKBMtge4PwFKInRgGJU01dSn7z5S7bppwIYlteWDXROyvcv
	jMb2fF+iMZquNBzjxjFUGNbOKpYuF1ACfHMrK0CQhUytl7bvyoz8a0k74Z1didIdcEiFDfef9Pi
	Geu824Ua1S9s04CX20AVa2Ur+3yZ+lnYPjjcJeDNl12z5XV+MCN3+FJbqDi29JglWu7r4NGWnE2
	y/HZRCd89shVEukE6YgMuCBa0T/JW1c9spWLLQJ2VWvS2Alv6kBANhG5csf2Kt6JUNr0rTXgrno
	SrHQhB1VbZM1pyIYllJdMk5swyu60jei8MBkYCdbID/kc7MAzCMc2IBd69p5/npZkKlawDx3m2e
	sOJpVWy/w49fn5+ZpFKs7sVM1m0oDQ/AdIg0+Qk/Vm72glE=
X-Received: by 2002:a05:6402:c6c2:10b0:6bc:5608:2044 with SMTP id 4fb4d7f45d1cf-6c16af7593fmr225278a12.10.1796934657565;
        Thu, 10 Dec 2026 12:30:57 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:56 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 08/13] selftests/bpf: Test the tx_extra_headroom decl tag
Date: Thu, 10 Dec 2026 20:30:11 +0000
Message-ID: <fd19faab91f99a5c40d0478578a7d5fbd54ef6b7.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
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

Check that the verifier accepts a "tx_extra_headroom:" tag of
NETDEV_TX_EXTRA_HEADROOM_MAX (512 bytes), and rejects a tag above it, a
tag with a plus sign and two tags on the same program.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- Use __tx_extra_headroom().

v2:
- New patch.
---
 .../selftests/bpf/prog_tests/verifier.c       |  2 +
 .../bpf/progs/verifier_tx_extra_headroom.c    | 40 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_tx_extra_headroom.c

diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index 5a31f04677e0..e11477589608 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -126,6 +126,7 @@
 #include "verifier_subreg.skel.h"
 #include "verifier_tailcall.skel.h"
 #include "verifier_tailcall_jit.skel.h"
+#include "verifier_tx_extra_headroom.skel.h"
 #include "verifier_typedef.skel.h"
 #include "verifier_uninit.skel.h"
 #include "verifier_unpriv.skel.h"
@@ -317,6 +318,7 @@ void test_verifier_subprog_topo(void)        { RUN(verifier_subprog_topo); }
 void test_verifier_subreg(void)               { RUN(verifier_subreg); }
 void test_verifier_tailcall(void)             { RUN(verifier_tailcall); }
 void test_verifier_tailcall_jit(void)         { RUN(verifier_tailcall_jit); }
+void test_verifier_tx_extra_headroom(void)    { RUN(verifier_tx_extra_headroom); }
 void test_verifier_typedef(void)              { RUN(verifier_typedef); }
 void test_verifier_uninit(void)               { RUN(verifier_uninit); }
 void test_verifier_unpriv(void)               { RUN(verifier_unpriv); }
diff --git a/tools/testing/selftests/bpf/progs/verifier_tx_extra_headroom.c b/tools/testing/selftests/bpf/progs/verifier_tx_extra_headroom.c
new file mode 100644
index 000000000000..21432ad6b111
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_tx_extra_headroom.c
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+SEC("tc")
+__tx_extra_headroom(512)
+__success
+int tag_max(struct __sk_buff *skb)
+{
+	return 0;
+}
+
+SEC("tc")
+__tx_extra_headroom(513)
+__failure __msg("invalid tx_extra_headroom tag '513'")
+int tag_above_max(struct __sk_buff *skb)
+{
+	return 0;
+}
+
+SEC("tc")
+__tx_extra_headroom(+20)
+__failure __msg("invalid tx_extra_headroom tag '+20'")
+int tag_plus_sign(struct __sk_buff *skb)
+{
+	return 0;
+}
+
+SEC("tc")
+__tx_extra_headroom(20)
+__tx_extra_headroom(30)
+__failure __msg("multiple tx_extra_headroom tags for main subprog")
+int tag_twice(struct __sk_buff *skb)
+{
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.56.0

