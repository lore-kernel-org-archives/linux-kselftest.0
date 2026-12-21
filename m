Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897426;
	b=X5vyxgPMMaubRhhD6bt8a09GDkbT3x8I125UQEqEc9hr/AfjEmLm2+EUbDSejHouKok4
	 TA0Lar4UgX49zHIXaT0fOGM72JsFGPGAk4x3Q8jenZIzEHI5NVxrKQW2lRQ0vWV2z6ZZa
	 PfaT9n5+J8kYDTcixTQU1lmmovxwhKQMopFxUpVfA0eVOxnbeoPW+gLf/qcSOvUwPdOea
	 mW23zZXWd7wlxuDlsD4v5umFfYTg0w1Puric28quI6p/JYu03h7RXG6MVCUh1+a4yG5Ao
	 CdLsvhfpTjAF3bvRMUzv8oyYWzJglN7V8DRqLqiuL63QUyQopioBrOCd5DQm1dKafEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uqO72aSdBGbW0y6W4oaIsdEe6lFC4VvaXhPis3bslyk=;
	b=JJwiv2u3rJtG19v/hjK1DBxtl/W7BzrmfEIFhABgpezzC93oqDhPw8VZ4AopKfC0KPVa
	 veoR4zWIZNz0tAcItzVDFxA9nVl5fwI9PNXPN/HZ11ws/tXbTmawy4xPYp4w9I9LL6TOv
	 hhy8DgNVFNv/Mq/pS/HSznnZ+TjD6LD8kEmBJdtjDRgUd31YE6ma6rOZoRVFTrADK7L6p
	 hpMNzv8jWPXPYft0PDeI7aKtknldTcJ40w1kvm7k/vopIT5l5g4YDokLVjF9+puU98HTr
	 5e8H3UIgFWidPrn6EtCDQslRYoLp1Cn6t+EqASg7q21rPLR54UcfR0Hecqg4IOVgJXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyD3R7rC;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5DD606A334
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 23:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF5DD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyD3R7rC
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-732af8e9c59so162297eaf.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897424; x=1798502224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqO72aSdBGbW0y6W4oaIsdEe6lFC4VvaXhPis3bslyk=;
        b=JyD3R7rC//j13E2JnfnHQp04Q0Zu0UDFqUY7UNRPO2S13UIvH11IVxHuierojwXQ8n
         aVD82rOmvE/DcOa6HJltxApIG31QkhO6vtALCSi2+30yxw2Jrj0L7RoHysdmiWAzmTVT
         lla/kxRMKyvBfXKrXFE0b4Xq7vV/zalrnZ9Ck2hMZ5vcBi/P2AkdZP3oqX1IX65mCZYj
         2IKmYSRUUwSDb3Wg1zZk7u2YPiRESWxAuyPZGjt0Lvs4Err9odXk8DBvSr6lQ60wiXd+
         THfgmRoHLE3pcUmRnHtoQvxi/stiN+qTpTXkqr2npCM9g+qT5CZQFshtnUzoeKIQZj/N
         JeWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897424; x=1798502224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqO72aSdBGbW0y6W4oaIsdEe6lFC4VvaXhPis3bslyk=;
        b=m/NBUc+DPOhvWurXGdiu8jJJiSMR1kWMxOXglfVtjyOIjF9+CPeq5/pqO23G9IqD/y
         07NcO7xnz22c7lnb/jyBygoVHZKxSEeS0IDwLeZ+R5WYCACJVHcvR7GbOljVHNjv++HE
         BVnuzoa4OmzPCpg71UhhXFmbw15uYy3JiRcyu06w+JXosHQBGIcVEOsKqKlCHL1eV1NB
         W5+PRdXG7ZYF0KhaqTQoZ5ZI9zJfKk68z156uF7UbQIzebVVyin4Y0ArpZBtzGfRAvGe
         QZDxqMRH96Xy2OdSyZSo5zLGSyxghlopV7hfqvxycFh09pTNGwOpZlMU4FGey3ug4WKC
         2aBA==
X-Forwarded-Encrypted: i=1; AL+hErHz0vTczY2sF+GAu/YKh8tCoVgjVVm0ZoGgydWtSIcXRlbJENLLnSniuCNLENcDkB5foRb/8dXAhDP8Qy3j85A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpJGhaD3LoNiK90TQmKwqCJgakYKdRltGyub73PUZhYFNU9TMx
	NutE4RGXYx0gJQvziOZlyn6O3+0FtXxJlaf+UcreAEkEcFh91/4ZcB3o
X-Gm-Gg: AZFdTZdTw/PETHsG7pmGUDib16kHte3GOtfcEwEkCGZxZQTYkXee1EXTqLC2XTOiakQ
	/NEo+GFUDwmAuO+LFlUubk57iqUIBobB+dpvlNkA41O+v3pcNgklVtWm2MuNevUaP922+FBO+Ne
	+L+g2CyYQJ9Kgpngbh7236QHLReoWQ0A74nenti2x6q4A5xUAzACWzs41gsNiRkJZCqxn69OtjO
	7lTGi7GHh8T4SRGJPITeg/vFif2TQShYjn8qjm02GeTcggmBoFwuYI6rit1+EjGMz5/RKP5NhoE
	RAS3EQqK0mtRGmjd53PLg34xXIvhVM/6ugr6DmlnOfegPjXDw1gilXV9ucn9MwmB90NRRKYnRB8
	CJjHXH1Gq97cEQ5dU4GLEPM52HTL/C7LaJ84dPIjqjaXNwlk++lwYFN+6cmYtSA618qbzd5tnuT
	ugzYLXL0Q3cd3JTsMo3ob2+Jn1E6rhKps2y1gIxP0lMkowRaDCl7ompJLOn8ae1oelGH2IbznIf
	QJtqLsF7fKbF969pYrSxe6NVyt954MiDsRF5t0zEIjbBdVOJxZMdKmc23eRsBTYwTMMzpCLgvq0
	V122uJXRkqRT1Ri5BwNK/Xe4hwMIHXsIq6Tkrk+B42OL/z49Q/9HKvQI1lZ+NgpM7ky79wFkY3w
	8Ad0PGRg9tAUniYRXOWNxkFbxEsTCGVR/mHwpaBw=
X-Received: by 2002:a05:6820:1387:b0:723:9bec:388a with SMTP id 006d021491bc7-73ac59021fcmr287149eaf.47.1797897424639;
        Mon, 21 Dec 2026 15:57:04 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51204326681sm7967039fac.1.2026.12.21.15.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:57:04 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>
Cc: Ralf Lici <ralf@mandelbit.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] selftests: ovpn: fix socket leak in nl_ctx_alloc_flags()
Date: Mon, 21 Dec 2026 23:57:01 +0000
Message-ID: <20261221235701.1021323-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

nl_ctx_alloc_flags() allocates and connects a netlink socket before it
resolves the ovpn generic netlink family. When genl_ctrl_resolve()
fails, for example on a kernel without ovpn support, the code jumps to
err_free, which only frees ctx, so the socket is not freed. The error
paths before and after this one go to err_sock. ovpn-cli exits soon
after this failure, so the leak only shows under a leak checker.

Jump to err_sock here as well, so that the socket is freed with
nl_socket_free().

This was found with an experimental script that looks for error gotos
that skip the release of something the function has already acquired.
We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I tested by building ovpn-cli with -fsanitize=address and running
"ovpn-cli get_peer lo" in a QEMU guest whose kernel
(v7.4-rc7-58-gdb76e4b3b62c) has no ovpn support, so that
genl_ctrl_resolve() fails. Without this patch LeakSanitizer reports the
64 bytes allocated by the nl_socket_alloc() call in
nl_ctx_alloc_flags() and the 224 bytes of the callback set that belongs
to that socket. With this patch it reports no leak.

Fixes: 959bc330a439 ("testing/selftests: add test tool and scripts for ovpn module")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 tools/testing/selftests/net/ovpn/ovpn-cli.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

For the test, ovpn-cli.c was built outside the selftests Makefile,
against the UAPI headers of the same tree. The build and run scripts
are not part of this patch; I can send them if that is useful.

The nla_put_failure path of the same function does not drop the
reference it holds on ctx->nl_cb, unlike nl_ctx_free(). I left it alone
because I found no way to reach it (the message has just been
allocated); I can add it if you prefer.

diff --git a/tools/testing/selftests/net/ovpn/ovpn-cli.c b/tools/testing/selftests/net/ovpn/ovpn-cli.c
index 00b80bc5157f..ebc1d694e932 100644
--- a/tools/testing/selftests/net/ovpn/ovpn-cli.c
+++ b/tools/testing/selftests/net/ovpn/ovpn-cli.c
@@ -204,7 +204,7 @@ static struct nl_ctx *nl_ctx_alloc_flags(struct ovpn_ctx *ovpn, int cmd,
 	if (ctx->ovpn_dco_id < 0) {
 		fprintf(stderr, "cannot find ovpn_dco netlink component: %d\n",
 			ctx->ovpn_dco_id);
-		goto err_free;
+		goto err_sock;
 	}
 
 	ctx->nl_msg = nlmsg_alloc();

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

