Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547478;
	b=yS+mPyztzmfh9FJQ44YlPpZJhsinocX9u74KAB4nZKCyy27PsWYPQvMol/G8oG1U7l/P
	 q2dddmHJhbqVC2lVIP+8lYYYS/otOSfmMBij4151S9ecYEhbmEUFMy2d7Kow7FxAAvifm
	 ZQUNAZ8LeanWpVuoQORcy4ogUcTDYQwFpbaOOCfqddXWODDxAqLXkITUs2ZzAeigvfzod
	 9Ru1u+ovGqcHdU9DlS3jD4Aua5K8+13znTc4gzWxa64cXLGgMouLuVaflqx59w2QwKXXg
	 JYqjSGcsEFWuNcz0eX1i3KZDahtv3Wt3iNrHIkZ6ueEU+KkF1IWlzaS5s/cSL0a3qnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FFs+q6ooyrbuwTLpDwDB++xQCJh0qh1VE+3pCCdCiTg=;
	b=FWNmdOo/1Wdb1i45Zg3oC1b9IAOCDvB5fFH9YlT07i/9EljqYRbL1xc6Q3Ykf5KEGbic
	 1MLC5u5bOkvH7asbwaVCR1DjPlLqRdMySQtNKi5J1weGecbljNqqxARSv4pD409W5uXKm
	 60ncWPTu+6gE2Ty6y5Hc47Gl4OZA67oxiMy8fUidqJCSr7zLrfdQgKd2lU881dMs6G26Y
	 Y/IXrkkTiRg7/adRdVkSCb+iGRt/HBHfd+LR73gLi90LyQOJhCseCYUryPQq+q4cCF/Hm
	 0OhpNjLCYvKQLiYqEDUQD5UMeeTaOkyN5cyEljCfl1OKoJCWtp1lHru8LvX8VBjQ0wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=SwEuE59D;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47091606A333
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47091606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=SwEuE59D
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1463574a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 14:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797547476; x=1798152276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFs+q6ooyrbuwTLpDwDB++xQCJh0qh1VE+3pCCdCiTg=;
        b=SwEuE59DEsuBcNn+A8ggEeWdp2g0dA5R4wcQ/LR5sloZsfW4Ck/+ZTqkikpecmLBiS
         z6JXCGnt0RWq+AADbPFztZIvXTDp8C1mbaxJWlZfHkPcgw9cU4Ld4LPrFCHUBv5qG0hZ
         SKd1LkTD56JigLtCCFFp4LGygp5w96g/2+a97wPtQf0GCqFw4EJ3DOkesBBEQkWpqGyU
         9RPfA2SEJRwDCfvP4QSXn/WS6bORU+ZjzGqXxoS49Ku4YKbMqG50cRDac34MiyXxbQbn
         OnyUbocPh/jRsBLjmo751F2jy7IknsMdEyy9X5VEZEy6ZwrcwKb6SV6lax1Oavja+45H
         1diw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547476; x=1798152276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FFs+q6ooyrbuwTLpDwDB++xQCJh0qh1VE+3pCCdCiTg=;
        b=BexTbofUHISGWr7ITnLmmW+6fHz9pXtfgxvqA0G4gTha/3rCvH93xsLMHXcjdzOHfn
         x2Z4+LNAErXdnr0BDaiZzpoIsjWXWLJlCU48djONaA5oKAtnl5/U6sOvHH8/ABymy+ZV
         KosOBGPmWSjWauUpnKzVEbTQc8GgU8LcuPTiX9A/0dix7C9+vIBPkgUC4x8VmGfvU8En
         uyEe0wN59EGWlQAGW1rZ1dNH2ONLXigDtHqJ9r5g3F6K4NLVZdBLn51K2eRY/u5fq1mX
         Dl8+Vw95AsI89e+IEEqNTeNHKwmdWibgM9WvR7bYivO4Vp++vduT0h0nUoBx6HF63+sD
         0p/g==
X-Forwarded-Encrypted: i=1; AL+hErHsx1uuUx55JDV4oUBvBo25sYSfGL6+wxHAUjlvPwJdD1BJW28bpx8+3SfNkZriakvczxiAC9QDx64P4e5Ew3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFleW2H7i2MGHJmAyX7RffhaocSwRUlzDX7rdrvL3/+takbmFKl
	jfh4wQ6T6JBHlBowlUAMIXJxb+/8u6tu9QIPVi3dkKBO2lYiihR9eFfBDRf26zBsiTk=
X-Gm-Gg: AZFdTZcS2wb0cM7VCBDWwpB6woebnGe9Yx/lICSfbQT1JY8O0onwNtvnvpnGkCNgK0n
	7ECO0pPtCn8RWc42baIc28w1aDflVJpW4uj0RERTZZ88YVYnotrnLVnXko8/cs/JARjPLNpwReG
	45zkjjWdDrYdLDJ4IUSI2neBUmYc9p8xINIuD1YxUZbsOkRgoZ1MTFi85BH+/EyXLY8/jrA0/wU
	T4UpuZNQjqR9psW4Qol8nn60oOErRDPCqjk3mFJaXQiDjnZBV+gAmyrIjD1IiLupFoF8A5zLzzv
	k+O7kkPxK4q7LlfJMnBP4rfFjGxZ1b6Fn4s8syFl8u+Xs8chhLxCEV1Jldr/kNcGHZkNVmRMRiI
	irufUtt4RBtq8b+nzci1jVwbLmNpEnFuQUb8bcJkE8McEbE6EMlE2rCgOk6lRGRN4cykpG1D5cN
	hvyWYiUpQ17fgsAn9bpgcuSjxKvIpEFmVsr1M8jLxQQ/iIeH2uvkoonD5FfX+WAeQbc0GCpN3Yk
	ojN20L7FPhZb2J+BumpoiBIc6IcHoST2nVlNNsn9g1V32kfsy/crkVeZQtAu/DXpj8d5YPRsh84
	kuFYQJSSEyk8xVBbA7SXnZytJOC+S6mqG0hYomeBn+f8a8zftcY0SWyQZqaQrvPFWqDaNA==
X-Received: by 2002:a05:6402:e05:b0:6b7:bffa:6f24 with SMTP id 4fb4d7f45d1cf-6cb2ed4518bmr1842817a12.0.1797547475730;
        Thu, 17 Dec 2026 14:44:35 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm3368558a12.4.2026.12.17.14.44.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 14:44:34 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Bryon Fryer <bryon@fryer.io>,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next 2/2] selftests: net: veth: test that TCP skbs go through the peer's NAPI
Date: Thu, 17 Dec 2026 22:44:15 +0000
Message-ID: <20261217224415.51884-3-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217224415.51884-1-tianyi@cloudflare.com>
References: <20261217224415.51884-1-tianyi@cloudflare.com>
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

Send TCP from a veth with TSO on to a peer with GRO on, and count the
skbs that go through the peer's NAPI and those that go to the backlog.
Every skb goes through the peer's NAPI, with and without threaded NAPI
on the peer.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 tools/testing/selftests/net/veth.sh | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index a7aa1a677916..2f981463d7a7 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -300,6 +300,50 @@ chk_gro() {
 	fi
 }
 
+# skbs that went through the NAPI of veth$DST
+__napi_skbs() {
+	ip netns exec $NS_DST ethtool -S veth$DST | \
+		awk '/rx_queue_[0-9]+_xdp_packets:/ {s += $2} END {print s + 0}'
+}
+
+# skbs that veth$SRC sent, through the NAPI of veth$DST or to the backlog
+__tx_skbs() {
+	ip -n $NS_SRC -s link show veth$SRC | awk '/TX:/ {getline; print $2}'
+}
+
+chk_tcp_napi() (
+	napi=`__napi_skbs`
+	tx=`__tx_skbs`
+
+	printf "%-60s" "$1"
+	ip netns exec $NS_DST ./udpgso_bench_rx -4 -t &
+	spid=$!
+	sleep 0.1
+
+	ip netns exec $NS_SRC ./udpgso_bench_tx -4 -t -s 13000 -M 100 \
+		-D $BM_NET_V4$DST >/dev/null
+	retc=$?
+	[ ${retc} -ne 0 ] && kill $spid
+	wait $spid
+	rets=$?
+	if [ ${rets} -ne 0 ] || [ ${retc} -ne 0 ]; then
+		echo " fail client exit code $retc, server $rets"
+		return 1
+	fi
+
+	# napi is read first at the start and last at the end, so an skb that
+	# the NAPI polls between the two reads can only lower backlog
+	tx=$((`__tx_skbs` - tx))
+	napi=$((`__napi_skbs` - napi))
+	backlog=$((tx - napi))
+	if [ $napi -gt 0 ] && [ $backlog -le 0 ]; then
+		echo " ok "
+	else
+		echo " fail - $napi skbs through napi, $backlog on the backlog "
+		return 1
+	fi
+)
+
 __change_channels()
 {
 	local cur_cpu
@@ -507,6 +551,16 @@ else
 fi
 cleanup
 
+create_ns
+ip netns exec $NS_SRC sysctl -qw net.ipv6.conf.veth$SRC.disable_ipv6=1
+ip netns exec $NS_DST sysctl -qw net.ipv6.conf.veth$DST.disable_ipv6=1
+ip netns exec $NS_DST ethtool -K veth$DST gro on
+ip netns exec $NS_SRC ping -qc 1 $BM_NET_V4$DST >/dev/null
+chk_tcp_napi "tcp with tso on - skbs through napi" || ret=1
+ip netns exec $NS_DST sh -c "echo 1 > /sys/class/net/veth$DST/threaded"
+chk_tcp_napi "        - skbs through threaded napi" || ret=1
+cleanup
+
 if [ -f "$YNL" ] && [ -x "$(command -v jq)" ]; then
 	create_ns
 	RXQ=1
-- 
2.56.0

