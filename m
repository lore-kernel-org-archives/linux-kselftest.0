Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224127;
	b=d1+K6Cn8JiMXw7ItDpsMKf34QbKuHgtJj54ek49XnY8Srstmz+QKukKRer+GUn6tVPC/
	 bBMSgmCelTahIP50EcYlHS3PK2M8GreAv7vnnCzADYLZFtv2cF6e/ATxEGUMJAp5WrvrA
	 0ugF6rp/sMZ7X7DaTlh/VA6e8w6IwL7HQvfZO2IT1mGZXsBMIcL6HWgWkbGNgzDHcptsq
	 oxbOgv95oiXOlwdPc/FGQSOQlN9wDd0PenfDbSO2HOujrjobnuIqAr2rarCQ3KEIf3j5O
	 25aClm7YhDsnnQbWSQ+VX3Oczqus/MLEsIRWwQ88tsRQn8zv++q3dMz/es7yC+GSSUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZLeJvJnqf34BAZ9NknXDFTIwZxlnPh3BjB9cZ64NZDs=;
	b=46/sMqL93Xc26IhRHG2vx/HgLDi9zCUG+9GSLBLBnr0W/hkr9SPy8+x/TRPAe+SrhztA
	 2zkR3yfnuV6Aqgfs5WT9RLk603waPgc5GtG7X/Um0Oh7unuMiCR5NrwZCifPK0rfx/kMI
	 4XGUf+g2RCHlyWBh8s35v/A2hK43gkcw3m0cHwygLmX4opKy4+LJb1oODLz5gALW/CPkL
	 LCOmD7HXo89THD3eOcU4pIowT0Ow2fnpyW19JoC6MA1dnSG+wCiedY/fnkt+jGfJPpeW9
	 E6Vd0XqeYZ5K5tDBYZiRgOCWkDuHG93NUJbsKBnl5VHDhZIAJa+AFn9/mviY5qx8enw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RKepfR+;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E0D606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 18:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RKepfR+
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so2936380f8f.2
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 10:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224126; x=1798828926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLeJvJnqf34BAZ9NknXDFTIwZxlnPh3BjB9cZ64NZDs=;
        b=0RKepfR+rCxJjgogMvGOum97btEIAJ+Q0sRaicPVyLM8Fu/eRqU6L6iH76tU2DPMsd
         8X93kUDhGiL+3gWO/jepN0dmcP/S6l147Zu2azDnSWMeJNP89ejykUhvsIZtHATJAlie
         EWVomfMetGfp4rwwd7WgfflsCsPd84eDxbIkoZIouBrecbQT0+AWH4UtqRLy2YI43Gsh
         onLlX2iShOAzUDjxNRK8DI6ZpZK0OxvZtnildDv5N77ky4EeOpCGpGRSHaVapmj4b61b
         twkiGh2rIkCMgdaS9b9xAt2noYxfnG5gVXfAUJxXD9xbqwMM/wD9wYeJd7aomQw4rk8d
         spOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224126; x=1798828926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLeJvJnqf34BAZ9NknXDFTIwZxlnPh3BjB9cZ64NZDs=;
        b=iWzolqkzGl8jzhEhnkv7VPG9YdOe1bcWOdWqSIH9J1G6ItoO2hRaqLe2DpzGhRzclh
         fxCRnpe7wiFitm8dh4wLm/0JDEY1p/C9ruMrcuqDmZcF7WZLhRm0jUg/ty4fDCuQAtPk
         FkjBVjulE37F/7LMTXe2ggYeF3YOkBhe1Kdxok639PhIQq7/Rph1paTbNscHrh2sWDGc
         C2hZDm6J7INhAYiewVK93PY1tPv2iBIVKmvYL4E3SeFLIMyYQiGaw/98FFi0woS1JH7x
         qUD2LFbkpzFXrlzLCJQm1LbbqE/w13wl49ChBUKHKnaXGEpMArXEcDlmKsiiaF2r9aFC
         n9UA==
X-Forwarded-Encrypted: i=1; AL+hErGG+o+6O2+zS9EvAWr8FkKlXui3E8QiAtcFCmMqOhN37MW8TENvMDeVlVh5EW0KU0+IMyI5NyJ1x5C4z3hB+sA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoEiMYeWvU+LlZbyKbGGDdAG67+f/AyzaziqcFjlMVLTNYamI2
	4/IRLaKzMBe/RBPma9SPsPpcaGg8evLcSR2FSCf/mPOQxs1LlyyeUjrt
X-Gm-Gg: AZFdTZeV4U1sM2pG7JQegg7Ig8uDGnigl+MMsSCtowyd7Eiek8vwni8yzhcVsiS2Kwt
	VtRBA2shk+lHdfjyJyMcJJMc7lAdPHkOMNUuyUGK08giTw8uZkcIrBZyCA8yBWzJ9seB7AONpfW
	pjW123TX9YZF5CTrpkkRm7xUxJWYJKxxClMl4rWiEEVy1bOt2xrbOyq9t4YO1A5viOgfJ5i7Vba
	MyWUZ8zqauD1V1Gf/DaQ3GqI0qX1gWmUkI0ZRbUk1k4fW+y2ODZbBO4CxX0g/MQdMBqvMm19EdY
	YfF+51DNHI0RancUhyrNU7seJET2NjJDO0rmsHgofnbm9auyciCYj1tKSpGbncAFAHgc1Z/cl5c
	KV3CSmoOr74RiFvNWbmmwTLohVe+WN5ISW0ULUJ0eTkXqXMiT1aEmhXxldx5BFJCwU18TbgOvhq
	K/Nv2R3iKKtRGTbFRYQo5iq2wkSto3hCvREU18A4i3R8/J4BcVIA8U9EBM1tOgZMzhPKHi2sV3Y
	O5m+vhjJyqjLc2P1rQS69bdSSvFW6X+eZbl9abYYgdi3c/xnTzCcYzXWE0fZwyoCEdho3WL+1qJ
	anjFbf/S6sA5CmE3OlcW4DU57znrDwD++YAPf5HK9zav+a/IIHyDtN0RNGV8XCn19OJoYLt11Z5
	u+j8wdhunhtq8lKEMO4ne2WHdceX4OKyVldQEgoIVzv0A3hfweZt1+mM=
X-Received: by 2002:a05:6000:61e:b0:48e:2108:4d28 with SMTP id ffacd0b85a97d-4effee7c914mr19826363f8f.13.1798224125738;
        Fri, 25 Dec 2026 10:42:05 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm22541521f8f.10.2026.12.25.10.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:42:05 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dickson.wu@certik.com,
	linux-kselftest@vger.kernel.org,
	Bohdan Tsap <bohdaq@gmail.com>
Subject: [RFC net-next 2/2] selftests: tls: check that close() sends data queued with MSG_MORE
Date: Fri, 25 Dec 2026 19:41:43 +0100
Message-ID: <20261225184143.1976951-3-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225184143.1976951-1-bohdaq@gmail.com>
References: <20261225184143.1976951-1-bohdaq@gmail.com>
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

Send data with MSG_MORE, close the socket and expect the peer to
receive it, as plain TCP does.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bohdan Tsap <bohdaq@gmail.com>
---
 tools/testing/selftests/net/tls.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tools/testing/selftests/net/tls.c b/tools/testing/selftests/net/tls.c
index 59e403b5f12c..8dde31d93ad6 100644
--- a/tools/testing/selftests/net/tls.c
+++ b/tools/testing/selftests/net/tls.c
@@ -1778,6 +1778,21 @@ TEST_F(tls, shutdown_unsent)
 	shutdown(self->cfd, SHUT_RDWR);
 }
 
+TEST_F(tls, close_unsent)
+{
+	char const *test_str = "test_read";
+	int send_len = 10;
+	char buf[10];
+
+	EXPECT_EQ(send(self->fd, test_str, send_len, MSG_MORE), send_len);
+	EXPECT_EQ(close(self->fd), 0);
+	self->fd = -1;
+
+	EXPECT_EQ(recv(self->cfd, buf, send_len, MSG_WAITALL), send_len);
+	EXPECT_EQ(memcmp(buf, test_str, send_len), 0);
+	EXPECT_EQ(recv(self->cfd, buf, 1, 0), 0);
+}
+
 TEST_F(tls, shutdown_reuse)
 {
 	struct sockaddr_in addr;
-- 
2.43.0

