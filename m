Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675714;
	b=uTA22umnDg/XEzME1w8XIhfzeocq5kE6CmKunPjiru/8ck/NnpWf0QY9++lSIFsjsgvx
	 Tsh5vfW2wMfy20FOlD8DUK5l+AtbiP1ppYqmu5dEwYfBRFhYLHK6GxAwgV9He3YjC6qNp
	 qjhl+065FgcCDDSt3/H0oY/87J44b2yWPmLGl2cHonl9dhxBFDoBEIjC0XqLznpVET2RR
	 J5yKYYNMcM1xnEZ2ZXrAJxfGb6PLsX77kv+/fY6zABnzawZE9s71p5N9L74KPuZzMH4zq
	 0vUORHyGJ5jjthKXDeJ6qmo2cUoesHPkanP8lVA0ULLJmp3YoJVHX2YVVo3I5ABGkNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
	b=XbtUfOOKWgkuBvB2oeBg92PbgOHGSfCdaGx/nY6OD12ESE/JsYrtMEc3D6Yy7X/3NMcz
	 jHEyq6AFWw2m8t3BQMBLvz8bKTNbdF27Vb04Po+T7YSORMngHts/yxDUsP5Rk1NkVpDQt
	 yWu56u/+F6mQYu+IA2Ere6RYituJAfNzNhiZPxANq6vD5JrgfGA+57YuFbedZ+YOxtXUG
	 SSKq9bFAZ+m61uitUSjSMzscsKO3vE9XnEvtZNSkO3fCPVm/JDU2ALZXT2+bqp3ZAEz/x
	 vX3wOA4a+DGbI9HZ9/BCI4R3pe4edQ/CKQgONMbnozIZuiy3S1kp6i7KmQccN8w+wrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM4ZpoBV;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D94606A695
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 20:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D94606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM4ZpoBV
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so2580145e9.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 12:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675712; x=1797280512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
        b=wM4ZpoBVpNxK363GT2rsp1vMoIQTmqecfMfnaGcFgCLgifJJOP9RDc7zFjnIUHMi3q
         BYImDIcAnt2znLeMgQPbU3bwZLJhNxeot+g+kDet+W0+SRefT1BuDOsoFQmoEK6RES6w
         EWmHHnUaw5A8oT2TVwbIYsqvCUC7VAtexYmmQUOA6KaTPvZLnK8+r1HwA/OqbxDaN8FV
         iAitjR7svrJznCLjOorIbkHix1uAcEjCz6UepHQ8Z3vK9yN6dQ5EO+Gya5rRIORlfAs7
         k0xMBnUqZz/SEZCuNT1DE8elcku7bXzQwbGPLzaNSCnMbZr9I+dEjg7YkHR2YenRabzI
         nXwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675712; x=1797280512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
        b=2g4PV9mQVv04znSJbi8LT043NkJIZ8tz6razWWqCprPpedUTdO4R2GNUYrqjhQHrjB
         cJe+q+UzlmdN0BlZ4LMwCE85CY50ugp1nLq7PMxsBQMbjLhh3FyGPKbAu4m13QShkX8D
         4ArHPZ6W8lNc9AH14i5EWTwwzwD+d2UIBIffz8IGx+VHfiQCxHVC8WTyGT66m72n0Wh3
         4kwKcUjc3kqvPGFCKRq2rJ6EyHDedNFg5bRpBXxaS2rCkF7XRARaCFt/ZRT7kd/8efpW
         3MKKLz2TUWSnUACdXsKATy7GRMwsO4dL4rC+czx3KZhQCP+UmtPoij55nMdDwrk4Y+bQ
         6Jlg==
X-Forwarded-Encrypted: i=1; AL+hErGIPEClGsiAi/l2Fth9pTda9vnT95jygO/rlPCqwYNE5Ni5JviN5CRChUvICLqoAYEnw7GMFZt8AHOpg7K4Kpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BVjFWhiCFc+0h1WgL4a7bc12UgAzcn5QAhv13G27Pi6jfGE0L
	sPrv/Dk2ym8AYc8Sjb4y+aoKpk3lDqwgsAtlfHVMYEPibyTb6M1PjNO0
X-Gm-Gg: AZFdTZeAHqWmcpXgJsSXhSO26njFC2gIdhQgj7ikRRoQEaFXy1vWxZfMNYRvYLz4XTV
	wYwHSfezK5JccsucV8xu03dVitO9du7n33tznNtNUuS1Rd9U2ylbDpSrLklqUhUopE9TtUTgeA9
	EGcT+Vhq4ost3kbGRM1b1Zu5UmWLGOoH5ezgKFkedH/p3bLNBIMN6lyeTvopgNoy7PUjbXwBaB/
	fNIhaHq3TvQwKIVXcG9vdDp4qA0SoAOLwsS9RfHYtC0HayLXlwXkgJdRmKLijbt6fp4tR5QA53r
	ew6Mf5QrhF1hZ11b0cTpVFqXYhpkV92b5GetlBcIpX23F5vMJL+5jQaIRdMzLstyVFo33AfDWlR
	DbV63xGWfctJuytTtQnXqB4fATXRe7tvgHu6isHCdgS7S8mt9VTS+6aMaCGAememW9a1VuaC02+
	bZlv0E0ZaECDyTEKGSDcK3nVSlSOHnPO0biQR7WFI/jVlX1i2CBdrbJFVmQXnb9Q8QKTtZEvMf+
	8N+hYSQinnhgUkA1gPTnt7LgmgvVx8ST/owo3QmNKuOyYjHxxlbNmo81nDtdlrJCSwlsMuJBk6D
	GitbnXJoV3Ys9zJkUvgMCJrXqBxafuaOOwqKNrW4KipCKQc=
X-Received: by 2002:a05:600c:524d:b0:4bc:541:3765 with SMTP id 5b1f17b1804b1-4bc06bd562amr14866035e9.14.1796675712509;
        Mon, 07 Dec 2026 12:35:12 -0800 (PST)
Received: from nixos.tail416d29.ts.net ([46.56.66.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e63626sm1678625e9.3.2026.12.07.12.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:12 -0800 (PST)
From: Mathew Kastrama <mathewkastrama@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	Leonard Lausen <leonard@lausen.nl>,
	Mathew Kastrama <mathewkastrama@gmail.com>
Subject: [PATCH net 2/2] selftests: netfilter: cover IPv6 FIB throw routes
Date: Mon,  7 Dec 2026 22:34:38 +0200
Message-ID: <20261207203438.433842-3-mathewkastrama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207203438.433842-1-mathewkastrama@gmail.com>
References: <20261207203438.433842-1-mathewkastrama@gmail.com>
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

Extend the IPv6 policy rule checks in nft_fib.sh with a throw route for
the probe prefix in table 128. The rule lookup must skip it and resolve
the source through table 129, like "ip -6 route get" does.

Without the fix, the FIB expression stops at the throw route, the
counter for the expected output device stays at zero and the check
fails.

The test was drafted with an AI coding assistant (Claude, Anthropic).

Signed-off-by: Mathew Kastrama <mathewkastrama@gmail.com>
---
 tools/testing/selftests/net/netfilter/nft_fib.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_fib.sh b/tools/testing/selftests/net/netfilter/nft_fib.sh
index 25e13197f..a29596652 100755
--- a/tools/testing/selftests/net/netfilter/nft_fib.sh
+++ b/tools/testing/selftests/net/netfilter/nft_fib.sh
@@ -926,6 +926,11 @@ if ip -net "$nsrouter" -6 rule add pref 100 to dead:1::99 table 128 \
 		ip -net "$nsrouter" -6 route del table 128 default
 	fi
 
+	ip -net "$nsrouter" -6 route add throw dead:1::/64 \
+		table 128 || exit 1
+	test_fib_suppress "continue after throw route" veth0 || ret=1
+	ip -net "$nsrouter" -6 route del throw dead:1::/64 table 128
+
 	ip -net "$nsrouter" -6 rule del pref 100
 	ip -net "$nsrouter" -6 rule del pref 101
 	ip -net "$nsrouter" -6 route flush table 129
-- 
2.56.1

