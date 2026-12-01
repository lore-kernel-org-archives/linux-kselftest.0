Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109158;
	b=u4LRI310loVXBZ2nuxOu6ArWhRLXtr/bzKuG30pH3JyM8FVz6WZscOj5cz4Zci0wNZXQ
	 zyhGdw5vwN3n3vxa1gWr/F/FdMhVfE2Th3xCtz/+f6S/qFYrOcP7rT2aMIMg29F5Fe/yO
	 3Y8hsKLjN7TTba/yrgBXM4WPu7SC4FL/4HL9+2e3Rr407haTz67Xu6RwhYGK7OxSGNyZh
	 7IRgjS40KiRVUIzMhTPfD1i50BFzZKn6URz3nZMRLSaMdmoBjkTZzr1kwLK9tuNk6Ci9z
	 h74sWgdrMYqgVGoBVORGE9VWqSO4pB0VK/pAjFjU2EYXgNURZ6fWNmMmrYelNSRBCQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
	b=xQCh71LK56i1RXP4UYFPF+RXTVco2qhrWLH76gcO6JEB3ikwMxpf4vvKP4norNMmLP2W
	 GIyd7F/FQN5stawOdIjhT2H+CKUJjDrF5sNPTIFR8yiKEbQvPr4rqyu66HqDAPRAP8jEn
	 z8sIh5Pow7o7OmuW6GE+GMNnAtAHsodVSlMzsdNdZYZ++YZ/wqfGpvKdaG7rS4tCv+iuL
	 R6W91Ofb4N9UReLOfphIErwGkgAJl38jmHUFGno14y3z01WR+Crb5jF9RUSf+l3NpTkjq
	 ffnR70Shy7GNeTPkT0G1FUvS4w6il+CumxSm5TsrfTBxgbk1yVY5aeDbGndfb2vmTeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVDxuzOi;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48578606A687
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 07:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48578606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVDxuzOi
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c499b5be0f1so155870566b.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 23:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109147; x=1796713947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
        b=aVDxuzOirOl7Ke3QEqoFrdkd/IBIOPmXygCr1TmZhiFa7QB8inlZb+ZjCwVHgTPmmt
         p4oqG0ytIj3sWhoQVcX+EFoYeYg1FrarbpcG++Tu/RQgTRjWQ0uP2FZ24DGXgc/tOznL
         sRDGOy+4Qkr1cygeokDG5kY6i8BDrLCnrI3iBiy32gjzVskuXRmutQQZ21ivvRmmTaJL
         OJut58OsuNp2/78XH1APl30FMgXp3gQMBDYazImUej7R/taWeA3UaKVD/cRpvZplfcIs
         9lKAf0jiIqxEZwZShWlSZu3VnjvfpVuA1kJDprrMhJAJ+WkI0HIk+hUF7Bs+eWPYOCKx
         4G0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109147; x=1796713947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
        b=Uy+MHztqwoSq645BDDOTX/8j9AQKnTSbVY8Cmg5Dt7HxS2QCYChoFGH2I+mjMm+Wt0
         vuMzvpxIZC2qUnrE8Sc5HBYodEscvMpohQrc/q0/uMefgToiwPt+UPfc8yVWEL+8qop0
         CAoCtl6NJ7HK2ywOF7dalxJfWnRiwrandGgG6o+PKaNVTT1o9BnVYMIRkjVGRILwAcUB
         +OgrH2uWJ9f6HKZ1DMwzlNXnl7XQVgP6biFnH/lCfgNAtQIb0+XN9P9rYqMsDGY5ydVL
         SeQfOqpLBc/rB/e9zAwOzv8n0R1Lbc5zvdK+OEJ1XCbRkOhImvSIbWOfYcfHuUV98P1D
         t7ug==
X-Forwarded-Encrypted: i=1; AL+hErGbrcFfC8k7UKwqV7M4SRHWLgsFoPDsiF0+VFpRK0jMRX7cmoOus+ATffewGLMY1IedBEDva7Jzk0Xzu3Wq5ns=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oNANQPOCXaUXJhLsRJD+GTPAJlAVuQO9tWDTLx3MjNQ4qZLJC
	ShBx/BQrV2iX013bjlcVDAgokmKQnUDAKdQXOrTJ4CZ+VvFvL8jJ9AKe
X-Gm-Gg: AZFdTZdLJIqU/NXsQC2rnrgg+C2SB4AOdazB7jUfH8X9fIhVAzdFxcHg69tZJK4lrrZ
	q92reT42tcbEZAtnlALNtToH1it55pZ/sm1XnTaAiZ92052HIW4tIQnoU7SIUYA2BT4yHez59be
	k0tzKYAhv5rRbdf0DSCkXo3Pd4+UQZ7CM6BAL+euE18B8Ket6quiLr/Ol3RriegRNtXzL+roh02
	m0UJgk+Nr3H9N8vgTYX4ztPpCvv2k+PxxyDutH0p6iCKSI4xUCk2gJ0BlIECm543Uu0IF/1cZv5
	x4sB6hho/vFDyycouXm4OpVYUPFLTOpoln03jrxX/HA9I/3NZgNtKwk+BkGZnaO2EaehYdnYRxb
	+yuhBnBR71NikqynsMThcdFxl2pqRlDqHu2VGp+Nt8ZL04Hs5yOB/WAypN/QHhTkOfLsiZJCsVW
	cLX11Ugdk4Cw1EYpUagUmOpM82lTeK9MTgF47WxwLDC8eXki+uRsXu3RfjQkbNMb3j4lPQPHv74
	7V9tT6N6Evp90N3LLUmFTpoRWt/ouesRJtRz2bqDHTvaucb+VSsDLdsGmJRqMBv5LelPsY9NZ3A
	tJ5uNTBunOiOtEHtddwaVwaTc+w2Wuiqt4pcSRa2aslG2/gmMOqEyX0gZfbiC9bcJYbf79Zs
X-Received: by 2002:a17:906:26c5:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c513b84886cmr2562803966b.4.1796109146531;
        Mon, 30 Nov 2026 23:12:26 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:25 -0800 (PST)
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
Subject: [PATCH net-next v8 1/2] selftests: net: veth: derive invalid-tx test value from kernel max
Date: Tue,  1 Dec 2026 08:12:05 +0100
Message-ID: <20261201071206.7311-2-emmaonana18@gmail.com>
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

The "setting invalid channels nr" check treats CPUS+1 (CPUS=`nproc`)
as an invalid tx count, but the kernel allows up to max_tx, for veth
that is num_possible_cpus(). On hosts where nproc < num_possible_cpus
(taskset/cpuset confinement, QEMU maxcpus slots, hotplug firmware),
the ethtool -L call succeeds and chk_channels() reports a false
failure. With failure propagation fixed, this fails the whole script.

Query the kernel-reported maximum with ethtool -l (the same parsing
idiom chk_channels() uses, first match) and attempt max+1, which is
invalid on every host.

Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
 tools/testing/selftests/net/veth.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index 9496b599d722c..bd0d19c49b7cd 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -569,7 +569,9 @@ fi
 ip netns exec $NS_DST ethtool -L veth$DST combined 2 2>/dev/null
 chk_channels "bad setting: combined channels" $DST $CUR_RX $CUR_TX
 
-ip netns exec $NS_DST ethtool -L veth$DST tx $((CPUS + 1)) 2>/dev/null
+MAX_TX=`ip netns exec $NS_DST ethtool -l veth$DST |\
+	grep TX: | head -n 1 | awk '{print $2}'`
+ip netns exec $NS_DST ethtool -L veth$DST tx $((MAX_TX + 1)) 2>/dev/null
 chk_channels "setting invalid channels nr" $DST $CUR_RX $CUR_TX
 
 if [ $CPUS -gt 1 ]; then
-- 
2.43.0

