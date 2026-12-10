Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862950;
	b=e3pSbIdjKCtoJlEemzpgDc/4oou3i1JO8ICyJXZ0Z56ZLC3kYuPHfi059hOwmSYWSMX9
	 JE9GiAbVc1fLSe8MdeWged4JT7BdhTku3869hC91NwND7vTrvDzCvUoMlDrWUce7B6L8K
	 1QtB9So6/548vb3v3InmWta5K0yHZvooZ8nqY6aTVl+yrdtqEFqMhGXoTw5kpEjN2vlV2
	 AwN45kqltfFFAOnPb/H76qJ6qp+uoVqroI+L+ZSWGI914vfMhve2s381U3221HwSeWD8Q
	 Fzmn0iaDCNI8XDuem4vFmP/K7VSsBdP8wSnU6qDCU5cV627uqstL0XHtGNXvvX7poMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0fL6YvGXzbM0jdyND+VGfMuxaV4Y4Qv1fWWAwRxut1Y=;
	b=dpk1qK5/a6Wg/9z3agneGkZ9ue1D41IhYIEQBEYrqAdSIIRPJ+au4FPj3FDTyVHY0iXB
	 8r3MOrspl8yp06I8vk34Q/oGC3fGJESw/FRIPcsI7iVyLV+NgriaHXAU+IbO59Y9KuD7B
	 /8q8YrQUm9Wa3HHpQacgF1g5L6yJjGTcIQr4hRGFIKdFRKqi+ctFJHr2LQDUuLivmea7X
	 c84KJtb1/jSeFCHlr5c0Ngyf8kMRzQJkITdkTlX+GnMSQpaHRnVfs/H2fZKkwEBVDNziS
	 u7/GDpH/WV1IBfAqiD0sMlJJZInwMRmiGPZHFKLG+7W5I9/pN+qczcOjljmTuVkOLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="ma2MscH/";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C81606A338
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C81606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ma2MscH/
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so735767a12.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 16:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796862949; x=1797467749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fL6YvGXzbM0jdyND+VGfMuxaV4Y4Qv1fWWAwRxut1Y=;
        b=ma2MscH/71cIBD4OP3LikpL3y+/CoypnBzZPTgk4YdnjsgsEDCLcdSmP4L3r9ALMlR
         6GOBnMkENXRR09ZXSoEinmq/5xCXDNTAtpLlo/twxUVmlT2FO1suC9K1diG9ly0SUix1
         dAkGYGx8d23c238Md5tdrTt+wuD95nxPLR1zDIXGh3CObk5tQcwhrSCyyaq2scQ8c2Ju
         Fu0Ma6upwiGtInNCd8owuz8Qo+Jz4Xx+2lrVAQ33RjEnkP+0hp7MH/t8sIntaN1bNdnp
         9zs2lPwDpu/sqYdC2nBlvoj8pJRFBt0YTXTpdEzWdNoBpzZeI9Zsr3dq+zPyDTcfgHMb
         P7rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862949; x=1797467749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0fL6YvGXzbM0jdyND+VGfMuxaV4Y4Qv1fWWAwRxut1Y=;
        b=W813gtjMKjfxOe/x/PHn7Wd7pQBX3LVkwnmjS82UnKDt1IIwwsju0oIuuelkDDJ/ys
         mJar+DyasNgskqlTdhETpKtReCGrcoDKxsHBSwZlgnSR7MObA9qlNm3ZT4plQIbBjL9l
         gXJsXh5RU3p0+x8A2EwiZ9aY7SPu4IxT88ww1moLOywa5SXfD9dSEg29mUr+auqp7U2A
         WKKdEtl1P/dA04NgfQ8nXa2/qZH3hLgt+8TXrAbn2MmxP1+Gisb78uorncJE5EgqWbLg
         OqCOLzuzu0v+LHkJDyoQZ3e6k0m2Luy/XhEFsPSywsBeR/WKMUs39PToISfH5O3G7yge
         DZkg==
X-Forwarded-Encrypted: i=1; AL+hErFCXka6PLWWhpD6nujVRfWwqe3Vkkkz+c7iIfodf2W5Fcj4g2/QfPCbYUUgA4HmQcgQ+tFJkOb8Jqs+DhTCHAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3+uMHAMWs0EMIo0D0zDALNf2OpLLOVUIki9qi0r6rmAw5Z7TR
	aauMLbrroYSGVOCcrMZurWxbSZycj0jOZC4OtCX5fRK91eEuTtH0Knx/CYkrYDpbcHQ=
X-Gm-Gg: AZFdTZfnwYKyvBeTFKTr9b5Fh2mY2YieFae4Y08at3GNc3VyvATZLsz1GCozAdHOWHs
	rb8BLsyls1j9pQZ9GJ5/BVAEYqoetV+033b4Z5XDEDta5Z/8QR/4z3IlQvk9ixy6DfRtK1CFaVL
	SWmfN1kEkXM3RA/zUNsDhaFdq8/SGliChdrkYHIAoNQBhF7DgfA/eW4hjKIaf9d8F7RRJPkWGJk
	gtuJFXVnH25jcbHNNjUQofeFtTWcgV7TWziUzetltcctP2i6FEm/yRk69lhqt2OF40D3F+4B5Vk
	tlt9I14F13J1aYvmu4p9EG3ZMxTY6OXk50Y2Bnj1TusiEp5GpGAmOVBtMTrIqcyKgM7XWSjvWm0
	wsx1wSckESrpgMHHhZUGhxWEwy767pWwLiM91dv+0/DRHRtQD7oldFhzogXwkiIt0R6EAwpKuab
	9aRgK7q6i+PYCOj54U2RhWTYyzvglAHiRgSMJGhH8jA9VdIRdJGMN2aQuuaNQvy/bZWm83d4Wbt
	hCQdSthLoSG8wVpNoA7+2hyiXoJSZtIdAENM3sx2B5y3iD+nId+CCxAsNxHN3IMYQJCCqgV7rxn
	imgn4jKSr6C4JWZfi2T1aGLDclxVhvtHrx80vV27cugt0b/DMjn1FeFdsmsakWzw
X-Received: by 2002:a17:90b:1344:b0:3b5:35eb:5e85 with SMTP id 98e67ed59e1d1-3b86f3861dbmr4616547a91.2.1796862949383;
        Wed, 09 Dec 2026 16:35:49 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:53::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d44d02csm1331678a91.14.2026.12.09.16.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:35:48 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mohsin Bashir <hmohsin@meta.com>,
	linux-kselftest@vger.kernel.org,
	Joe Damato <joe@dama.to>
Subject: [PATCH net-next v2 1/2] selftests: drv-net: netpoll_basic: report the number of polls
Date: Wed,  9 Dec 2026 16:35:36 -0800
Message-ID: <20261210003539.3106602-2-joe@dama.to>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210003539.3106602-1-joe@dama.to>
References: <20261210003539.3106602-1-joe@dama.to>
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

Print how many times netpoll_poll_dev() was called, to show how much
the test exercised the driver's netpoll path.

Signed-off-by: Joe Damato <joe@dama.to>
Reviewed-by: Mohsin Bashir <hmohsin@meta.com>
---
 tools/testing/selftests/drivers/net/netpoll_basic.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
index a4dc68c828cf..331cdf46edca 100755
--- a/tools/testing/selftests/drivers/net/netpoll_basic.py
+++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
@@ -290,7 +290,7 @@ def do_netpoll_flush_monitored(cfg: NetDrvEpEnv, ifname: str, target_name: str)
     do_netpoll_flush(cfg, ifname, target_name)
 
     if bpftrace_any_hit(join=True):
-        ksft_pr("netpoll_poll_dev() was called. Success")
+        ksft_pr(f"netpoll_poll_dev() was called {MAPS['hits']} times")
         return
 
     raise KsftXfailEx("netpoll_poll_dev() was not called during the test...")
-- 
2.53.1-Meta

