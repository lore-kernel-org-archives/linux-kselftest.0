Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109159;
	b=rSnsj1W34SnHYnJ0ZbmAopiXh2LsP+liql82tbigQJSKGrx2bdvZSiUYx3m3yjINJ/Kx
	 HUVNddsFLwxeCeXa46eTQ6wQfpYgSyNxBprlTtjuKVAF+n+6DD0/uLbhxu4Ugs0J2iX9+
	 KaDEDjqosYFoA9ApvpZvk4O0C2h85DJATJxPcL3L4qq+L9IeqQVbpwsVB+4zkHQR+qIxo
	 VbAjw1SXchOAmIaBGA6e+VVNyU/7+DHmzMEibkelb4U5NQdEIuZAta26Xr+AojW32K/Du
	 rtRHtzrMs3YeQIN7fs1PmVS2yTrEO7swPZDVIzmLCpFwmbB4mBOa6LNRaP1kKWAuhfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
	b=3nQ/+U2eXO8j2EXuyD9KS2WCBZ1iWW4AI7FZCfVRmBV8bEfxuFuYN0dAULbYBqegEHsf
	 tuI0HVfLGJwsm1FBu/B/qzYH8gjbt/qG73RTkxWjXUdb1B+KiJkk82R2Gg1Qy662T71db
	 iMzXXbQMJMLRnPOpPW1EzQbZjTrlv9n4mqpz0V8xunOQzoFV6i9NZY1d7X8EDLzB/wJyq
	 fhFYlvXFaBdumMXNgvjt/cmhqfw0NVKYU9DfP2nuguT+0KbhbGI0ju4a07PBKhRmnrVfV
	 0xLJvqrkZcQZN+oB3xipD6khfSoRO+TxaGnt8yiLBEMP3lr4L4TqDC2CBVT4LJjUFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FO/A2iO/";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A3D606A6B3
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 07:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A3D606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FO/A2iO/
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso1769063a12.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 23:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109155; x=1796713955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
        b=FO/A2iO/c10JUdFZU18aR3PAnQhmaWFIRWT2+XLQdmtZdr0qpyAPeJUoQqmvIb37Ha
         G3OWZo7iJmpLF4ZrSLBDAN3RQWONB8KpMhl07rk7jOnhjNRh36paNNn1y3RDnVXIN7K6
         UxVa7DlAH9h/SgrhBCNkM4sFNJQRbzU26+KAgL8yCadA3019/E+HHkElBYXzGrLKcwyy
         iujt13qTDILZyOCkYzi2brPWIcVVcMNBi6mvMVSHnGnDpk9R+M8vy0UsARKL5Uj0XUg2
         nKi5+YADHceHV/cKf+fpVCG40zSowfmrcZUjF8fD4tDysdtWkfKFKfDNh7J+pSSQhP1o
         6Fng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109155; x=1796713955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
        b=ZqSmQv0Lh4RbZ1kMi6n2msfGvickl6tOLY4MxzSvzQQS+mqcqfxpf4AoUnQvm2dYqm
         LKGbTaJlY/B9ZSni546dFmANwNTkMJGisL70xjP9ZLfUSDdY5ecgrpUZn6F3lbcddzhd
         oq810pdlkPaRRHjz29iyOenJiWFzKoB3gf+OmJFrjhSFbYweILPFQUru69Cz6oBqdxmc
         PSU/GmS+TAenmqm6qw4IjAWFCP3G8cykvJlmHDt5V04WYECGRI582FEbyaQ78eo9hLtK
         GeVGUgCNlSnBi2Hp4+dvUZqsGO1HdiQt1nlOVZPk1o/AiHI6xQvfcozpDsSF21djOZd9
         UD6w==
X-Forwarded-Encrypted: i=1; AL+hErHUWkTkpEVoquV8PbQKbOqknuXtSlugm+Yuj1OCx4SlFu02QZbySd2KPOzyCVxjiWeimtU/b6YzUXtLKhWtX4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IKeZqClTCx0lzug/HVGXdh70Ya1aY4tRKSxPZ3+rfSvriEcwJ
	asqZh1Nsopu75ugDdt21ige+NHZFM2B8p5eq7Q2Gs4tWXos0IfIj1Z1j
X-Gm-Gg: AZFdTZeKgIBbG1fKxqsZlXUtrQ5K5VgyzUKcqNmxP10tG03opldK6mLlbm/t9Sf8G1T
	HiitfPqYo/zpZcD9pWK4f3R4q0y3c9cwOdh0aGDecPPrNZSH9tuh/z+gjTp6PEE9pX77D6bEVJZ
	Dkfkkypu5oOFg222hwjLZwBJtpDM7CLGbfjJoeDbQs4Sdtn+YfwNUglJB9wdx/c1cY1hTLw+vZw
	gKKDpKJ3FQAymD0I0fr5YsXAz6QgLcMvKrvddPt+OpHhwWHGFHpAwcNBFKhkijVwyAG/WoU8Tis
	flN4oK8Ri/iQFEfP9r+0MG9ZXXprcGT2op2IYn8HfX2QgMjCRtPOJPR47Kif7VAfdLrOckCkm+M
	XZwbrTbdFx0CRJOJDDCh2kJoNZ1Jy5eUR+0OBUUPo5lJqi/ScrFDsgQRW7lgC+VrxUeYmXydV4g
	6JxbwmWNTwH3zOfV5DT+pq06/9OPydo1FSoEsHXpic/lzje6MiT4NJnXo/l+/lxmIF8Gtq7mQ2e
	MVL0g9XJIZSHvOqr56GUSlETETyyevvaNI09o3YD0f5YPdllHMYMahHmTkbsVQ8+LXIbs2YYmjX
	XqFtKoEVMcSIBTl/R23fgRnbzCnZF2IKZ+J5pVyWyRlzmmLEFrLUWnv8S26NRyZ7UwpdXePjdA=
	=
X-Received: by 2002:a17:907:e83:b0:c50:a6c8:2606 with SMTP id a640c23a62f3a-c513a1cf79fmr2696618466b.0.1796109154872;
        Mon, 30 Nov 2026 23:12:34 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:34 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: tianyi@cloudflare.com,
	hangbin.liu@linux.dev
Cc: willemb@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v8 2/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:12:06 +0100
Message-ID: <20261201071206.7311-3-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201071206.7311-1-emmaonana18@gmail.com>
References: <20261201071206.7311-1-emmaonana18@gmail.com>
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

chk_channels() reports mismatches with a "fail" line but never sets
ret, so the script exits 0 even when channel counts are wrong. Every
other check helper in the file (__chk_flag, chk_xdp_feature, chk_gro)
sets ret=1 on failure, and all chk_channels() call sites expect the
check to pass. Set ret=1 on mismatch.

Three more checks in veth.sh print "fail - set operation successful
?!?" without setting ret: "bad setting: XDP with RX nr less than TX",
"bad setting: reducing RX nr below peer TX with XDP set", and "bad
setting: increasing peer TX nr above RX with XDP set". A kernel that
wrongly accepts any of these invalid operations would be reported yet
the script would still exit 0. Wrap each fail branch so it sets ret=1.

Reported-by: Tianyi Gao <tianyi@cloudflare.com>
Link: https://lore.kernel.org/all/CAG4wq-cd01i7YrcFPmma=BXUcwn_PK=wneKW=vyEBYzQ3Bn7QA@mail.gmail.com/
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
 tools/testing/selftests/net/veth.sh | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index bd0d19c49b7cd..a7aa1a677916a 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -192,6 +192,7 @@ chk_channels() {
 		echo " ok "
 	else
 		echo " fail rx:$rx:$cur_rx tx:$tx:$cur_tx combined:n/a:$cur_combined"
+		ret=1
 	fi
 }
 
@@ -579,9 +580,13 @@ if [ $CPUS -gt 1 ]; then
 	ip netns exec $NS_DST ethtool -L veth$DST rx 1 tx 2 2>/dev/null
 	ip netns exec $NS_SRC ethtool -L veth$SRC rx 1 tx 2 2>/dev/null
 	printf "%-60s" "bad setting: XDP with RX nr less than TX"
-	ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
-		section xdp 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
+		section xdp 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 
 	# the following tests will run with multiple channels active
 	ip netns exec $NS_SRC ethtool -L veth$SRC rx 2
@@ -589,16 +594,24 @@ if [ $CPUS -gt 1 ]; then
 	ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
 		section xdp 2>/dev/null
 	printf "%-60s" "bad setting: reducing RX nr below peer TX with XDP set"
-	ip netns exec $NS_DST ethtool -L veth$DST rx 1 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip netns exec $NS_DST ethtool -L veth$DST rx 1 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 	CUR_RX=2
 	CUR_TX=2
 fi
 
 if [ $CPUS -gt 2 ]; then
 	printf "%-60s" "bad setting: increasing peer TX nr above RX with XDP set"
-	ip netns exec $NS_SRC ethtool -L veth$SRC tx 3 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip netns exec $NS_SRC ethtool -L veth$SRC tx 3 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 	chk_channels "setting invalid channels nr" $DST 2 2
 fi
 
-- 
2.43.0

