Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397897;
	b=NWqBRgYEYtLtpVYm/s1KsCwK/6yHVgZIeEM8WMwae+mP7GBnStLkcjLV0Ieuj2zH6lPM
	 wNoHZsDOuZbhxbG1O/A9c97TjpTRfjz6UwtdIBqZWwVGv+jlq6urr8h7b9/y3mqbZnP4S
	 qGcqu0wBIpfUTkk7kOA7mtxchOQmFHOs6z0T+zF++WXPhyrfNEBCtNGA8Ja7SNy7q5AXy
	 FKOPbowZ7W7Kl0p4cnx4xQ0YyN8ijNWP0cOF5YKmQnXsmlCocS6KOmeZ5UjL7K4wya9yc
	 b18jSSs7Z2k9P4RSnJn5QivvQVQIKPvodNYba3X0CFKnp7iFYN53oxcx4jSMI3PDMsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397897;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXb1gaxSxRQ74X6/3N/3UrRhgfLebAKT3jsuclgCPUU=;
	b=zTgEwEoOygaNv+7MI3J+Ro0IHwomTdA61VjwIB80SUp0Tkjp55efXsg9f6kGB85QitmP
	 fv5k1WAGI1u0wdH/ciTs2xfkd4nrLRG1n5ACyI35gUF5f+W37PmhPVzLeF1QpoYj7goIu
	 w4Cm4V1ywiMvckgKlMhs0Xp+pia7GvLOcToMPw6ljhfqJKqIAEUMpMInRIvvT5i82s+Ln
	 pduvJqCu39ReKZyB1QOQ7/0zbgfICw2RN5Y44Em24FiDCMNrUhSvZA0itL+Bdc/u+DHau
	 fEVPEzNE59rBs5twWppFSBnnX76rkRQfdbm9DA81C3Jr0ZiHm0oh/db95LsTKf5/esQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=YG1Bw7MR;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60368606A322;
	Wed, 16 Dec 2026 05:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60368606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=YG1Bw7MR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797397894;
	bh=vXb1gaxSxRQ74X6/3N/3UrRhgfLebAKT3jsuclgCPUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YG1Bw7MRDQpHPwM6KbqrFYX0sGCKXW0aXXvzUm5cZuc5RlXqQodZuOzGQ/ySNYA9g
	 rUc+AtrE0/LkmEUkS3PqqzAc7u31kdkAFvZZNXphCSM8RGOXFupe9Aus10KnQIBb0a
	 5Ms+4SpdJzv+PRiJ33+zED9ufk0h8X1gSt/ryo2s=
Received: from plucky.tail0b73e1.ts.net ([64.186.242.134])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2C8010A2; Wed, 16 Dec 2026 13:11:08 +0800
X-QQ-mid: xmsmtpt1797397886ts962uzb6
Message-ID: <tencent_21A042608A203B4D7139ABE1C60C16C8E50A@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25Gw1nKNtAuP5Naq64GoTB4GYpRJF/7oROjTwBpF1s+5PblcQQbos
	 r3p2EGdZdzgifupLxsD+u0jiKOgVSIDpBtohZgXEbKp+doJQqzV7jDimFtT1IRqdM4zLyLp7c3JF
	 D3HRJuYARvefNAvof/I2CLaIRFUSOfy0YALimbcPb6SgU5WITcwM9WyEbotO/SR56dPFv2lwi9QI
	 clEEPu5aq0z5sRgtUUXge2XTS//XAGuG/blkQn3Ug0JBEd/WxttPULjkWUIxKEnMZllmWfCkTT+G
	 1FNOS+gh1m+UodBVFQ7hDKC/YtcmB1OyfkMiNGJpDFgpz5YYXibmRrfxnHiMlH/HhHuu7HKjjhEv
	 iYpdql5akErd6hO/FfTdo8lQYhW9HrkvWE+gkHzoL7aKTBFASKCSP7RoYdVM0OXV8DIsSiwL5uGD
	 pV9m11v2IP33r/nhhtc7gS9wQm0k9ZaEedl2GRBW2Q36Ypy0T6+9eoES7ns+9NyEYSvfQHTG9MF+
	 fMxxjd7YopPq0IyzeC/t/YIdQ08lsBHiHLLf6n1arHwOHD8oQCH1wKaYzSwgUu3XeBXZclALe6aO
	 I9UvtwKxhX8ps/dQkW+bKcoN9UfSRyBIfC/3Tuo8/hBULy8NNezcy3y44WmL7MJuzE9Gumgh3dsk
	 fqcpprTjwSKCHyKFFZZI52jC1VDe884EFMnmS3y1pgTMaGCBXQs46mScKsSr5yo3FMBaoNLFhaxk
	 GI+H0J5d1UdzXs7yVCYrJGNz23dzb6bh/Zvy2PJEOdQfHvbS5fHu2VYrNAWmjgz+TJvxgB0HOmYf
	 VgeLIuPxy/NOiLxTgg/rLoVEcgLbTPbI5jQG/EAxIVNfMfs/IS+BTd3eZjyL+STLHKH1Ffstx0hZ
	 fsgBnQ4TU/5ucgXFUR7AAuSIzMAQCeD9ohvb/4LnhLwTObWnfPfAg7+2+4tDDmMh/9pgJGShKXoW
	 RyM9vZNTT/imxO0sSgdYo1tiaBkf5+oKcAzd6l2IrfJhoCU90lVL2npcOZmT3038SiCuHEKb727R
	 HfgKF2SQwpXglTvV8Tz6MVP0KqJ6gvXoxkl6F/DoJ5qxcbIAJBgq/UplT7ynjwddbkJP+cxrpxWp
	 w6QPp8C+ZUJzWZapobnEG64h9AwgPpMOb38ZFqxPD58B4uTvi58M93WFep/qsJed1lSQlr
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Zhenchen Wang <zhenchenwang@foxmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhenchen Wang <zhenchenwang@foxmail.com>
Subject: [PATCH net-next 2/5] vlan: scrub skbs when the real device is in another netns
Date: Tue, 15 Dec 2026 21:11:04 -0800
X-OQ-MSGID: <20261216051107.1248419-3-zhenchenwang@foxmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216051107.1248419-1-zhenchenwang@foxmail.com>
References: <20261216051107.1248419-1-zhenchenwang@foxmail.com>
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

A VLAN device can be in a different network namespace from its real
device. The VLAN device can move on its own, and since commit
3b27e105550f ("netns: keep vlan slaves on master netns move") the
real device can move while its VLAN devices stay behind.

A mark set by tc on the real device can then affect routing in the
VLAN device's namespace. Scrub the skb before vlan_do_receive()
changes skb->dev. Preserve the packet type for the PACKET_OTHERHOST
check; the VLAN ingress map still sets skb->priority.

Signed-off-by: Zhenchen Wang <zhenchenwang@foxmail.com>

---
 net/8021q/vlan_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/8021q/vlan_core.c b/net/8021q/vlan_core.c
index 1fc6ebd33132..f207ffbe6107 100644
--- a/net/8021q/vlan_core.c
+++ b/net/8021q/vlan_core.c
@@ -29,6 +29,7 @@ bool vlan_do_receive(struct sk_buff **skbp)
 		return false;
 	}
 
+	dev_scrub_upper_xnet(vlan_dev, skb);
 	skb->dev = vlan_dev;
 	if (unlikely(skb->pkt_type == PACKET_OTHERHOST)) {
 		/* Our lower layer thinks this is not local, let's make sure.
-- 
2.56.0

