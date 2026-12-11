Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980759;
	b=DXtk7TjnpoQX+ToWKR3R80gHgvj1Ww1FrgIhsqYjLJuWy2h/zLldJ+w7gKvVy6eJb8M6
	 GaNuWovGTWax6d4N2JXjtbUBJMbA+SLySX/8sxpd6jFjUgXzTICs4MEnB9hS5aFtxjVHo
	 8v891G+1pnxcyNMw3HDnAfOP7iR/R9djB3rv/kXpy/OyCtsDkVZ2aEvK1DVuHcSTy3+5E
	 z133XDeONs0DGKaJ4pJ690JdiLcb8AmztSsbTr/y5XduaEi2TJdznaDB0Jb7LaZ0t8758
	 potb+K+DCQxl07jfk7U3sWV1l10gI46BF7CjOCnRHw9fBzUjwebCx+01e0MB4iuDqPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
	b=ieMUOXTKvbbNPy2j+fWSI5MvSI7RsxDVCOz0Snt3e7qyEZIODhbLXLVuIEeeAODAJixy
	 rA5rpIC+CRr+A2XuaJvmleIyTFDpCM/7bo07TL5lpRhB8XUFw5W2IPLN4WaL4MkVz36OU
	 jnH69rk2N/xGIuFnm0+XryHjtD7WUoxciyUNkq+xJPY+io8WzaAU6CykR8U2R3cnNRXno
	 vWKVcwjdkcBDV0pKDX1YzsAD1+8oJ7hoBIvmtsWEQJCbK1TzP1C3fD1hpmwa9f3hCsjt6
	 1idzzdihbiiFOdwRv2t+YGK0aXryDceRjTN9Jgko8kz5rX7fJwh1+1+T8yawj1ifDIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2cAyRLt;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EDD606A688
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 09:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47EDD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2cAyRLt
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55d67e5a29so67416266b.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980758; x=1797585558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
        b=H2cAyRLtaQtvMSkCSrjvnusCTLDaOt/BA5MlIYESTubLh1P4xMLm1uoCoKi3XoEl/L
         2sXUXD0h+0vqZpgUQI7Rm0EnSBuVd4s7V7zk6crZd51fLGYawZ3Pl849BhUN0mmFhZZt
         ThIsdHwZgtyDkI59Zs7xuiF/o+CUwA5bRVP0z7kmdxcv1Yzb1lxAFhZxNl9ADyiS35VF
         iOjisMwl8FAD7tUvT0wwtHNGmoL/J6P3yXIjW5lUNKy/M45+d2PUH2ao+UEHKd1eGftL
         5brPPGeoOzsYfBfDNwx5x7l+tLM5JdYD6gyNFtPhXzA3EL5KX/QiZ8QKdO8ieexxR8D9
         Gp1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980758; x=1797585558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
        b=iO9bv2YW1wvbe4cCd87B3jozkbetHK53GsXd9phWM49EbmgUXnVvRW3qhMP2dG0OVJ
         i13IzkygWBpyWEb3TPUm9NPE2SaX9Mxqum9IP0C6N5ZYXwnMgQeneTwoZf/FqYHoVA4x
         g1lqsw5m1Ta40bvWcLbikhqylaOLbbtDNURAGZHLAYHBVK2E4cUXh9A/GYDMGuK1RyYR
         Pf8yN68M0HcwHofQ1vv8ZqsJ7oKGcxPKOyX/RbwqS5nQpdAeOTP9/ZTvqcx4BKukl4Km
         ITw5iqsd6NKINOqlY2FVkHLhcbfGxc1PYPzjQzM40SEraRZG5uvzj6Uyzcd7xJ/6qukP
         W1cw==
X-Forwarded-Encrypted: i=1; AL+hErFeGAUHFdbxiaynqLr39Z0bIpKtSqaqb2A90cs0g51N23bV2XdQdfPffEHjE9/ifl9pifMh3YPmAVHlLurW1gM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm9xNnD+BUFx/lWlP7an6FU/HRd8m+CD65OljZljRTVp2AnOxo
	nn9lp1xAe9/zJVuvBvCmC0uDSQ43H778T/krWXmnev537SSzFR9RGPz/
X-Gm-Gg: AZFdTZeXx/JAz5e35TaNqGJl7LS254AcbHtF0PtgtJW4ep+XGjKmd0Jan4/Z4ffrK7Q
	E/OXTJwxXbaKtMHusmgWNdrs9z6CuYtduN+xH+rz6kuTR26F/NoOgheVTENn9/YPLjO+12Q/htj
	1wEwS0BbvfTiju3bbh3VxfRaMSS1/gPqla0mbaRfx5nApL8cy1bMgV/WO9oDZgCX3TIuEw+Z1+M
	nlAXuT1I7C4i9xOGMQHcKmE6wfsvj/fNmX6MzMqSyJfluB/4uxjINWfOdDVJwGkFrkWtizRRPOy
	TY1hwXdTRQhaWq1zvw7DLf66nVMxKzOJ1YnfaGRUX8VusxaySIfBQlQDl/XoCKB7D6SQnVEvHPt
	px1O9OmAP4bb0oGYiUF89kO6833XWSpoigm4exWF8WTsy09oS+7U7AJ5HtncnT7+XCyhxOi/vrr
	EGB2tP4ZKhlFOqhW+GxnkMWkUvT4HWjjHw0eiZgHHIn5vFV7H1EJq+WAsGIV7hOBr8l0iG/YKub
	aAA6rSPANxNuyM5TNvYSNe7kOBkX6DW8zOLCcpFvQCiAnmb9Sar2ST8SO49EzGwbVCruHTGfmzy
	lPT5Snmjd5mqemN5FUAr7zOFGcL2hkRTMUFqupeVImwAVc1rkdSptkmp6qQO3AMDF1lblg==
X-Received: by 2002:a17:907:1caa:b0:c55:8c17:3798 with SMTP id a640c23a62f3a-c55d11792e9mr130401366b.33.1796980757543;
        Fri, 11 Dec 2026 01:19:17 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:17 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 2/3] wireguard: peer: wait for transmit_packet_work on removal
Date: Fri, 11 Dec 2026 11:19:13 +0200
Message-ID: <20261211091914.20358-3-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091914.20358-1-apasichnik9@gmail.com>
References: <20261211091914.20358-1-apasichnik9@gmail.com>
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

peer_remove_after_dead() flushes packet_crypt_wq twice, the second time
to wait for the peer's transmit_packet_work. That does not always cover
it. All peers share one encrypt ring, so an encrypt worker that was
queued for another peer after the first flush began can take a packet of
the peer being removed. The second flush waits for that worker, but the
transmit_packet_work it queues is queued after the second flush began,
and nothing waits for that.

wg_packet_tx_worker() can then still be running when
peer_remove_after_dead() drops its reference. The worker's
wg_peer_put() for the last entry on tx_queue is then the final one, and
the loop goes on to peek peer->tx_queue. If a grace period ends in
between, for instance across the cond_resched() in the loop,
rcu_release() has zeroed and freed the peer by then.

Flush transmit_packet_work after the second workqueue flush. By then no
encrypt worker holds a packet of this peer, so the work cannot be queued
again, and tx_queue is empty when the flush returns.

Pointed out by the Sashiko review of v3 of the previous patch. I have
not reproduced it; the change follows from reading the code.

Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Link: https://lore.kernel.org/netdev/179586151692.3135.13303430947283381708@kernel.org/
Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 drivers/net/wireguard/peer.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index a1eb33b07..42bcc33df 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -130,6 +130,14 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	flush_workqueue(peer->device->packet_crypt_wq);
 	/* b.1) For send (but not receive, since that's napi). */
 	flush_workqueue(peer->device->packet_crypt_wq);
+	/* The encrypt workers share one ring, so a worker queued for another
+	 * peer after the first flush began can take a packet of this peer and
+	 * queue transmit_packet_work after the second flush began, which then
+	 * does not wait for it. wg_packet_tx_worker() reads peer->tx_queue
+	 * after its last wg_peer_put(), so it must be done before we drop our
+	 * reference below.
+	 */
+	flush_work(&peer->transmit_packet_work);
 	/* b.2.1) For receive (but not send, since that's wq). */
 	napi_disable(&peer->napi);
 	/* b.2.1) It's now safe to remove the napi struct, which must be done
-- 
2.43.0

