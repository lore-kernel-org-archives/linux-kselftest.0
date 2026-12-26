Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295650;
	b=Bsvp7YCUNYZgqXP39/XGval2avaVJW0rNXVdboW9B/o7l9hcU2rk/qTamvydRBakEsvU
	 RE94DoUJLyzkl0Rp5xIEQRU3T7e77d5FHS9Pu4kBpY291mKoKwLsX4Kx647OVpmFhWzCX
	 g2ULBNRdK0ntoWq1UsMzdot0UGtNVpzRjFuRE0JLUROwO/8QtHfWImmlnjIxUOVWP0Oln
	 SSr8mRygOfFGy9+MrwajxrHk+DFw7ODo5mK1Mzq2s75U1VKTAoGAlUXks9bUg3wPV1gvh
	 MUpJIyZLgmXcung/G1YnfMPgeuTO88TtELPCcuWGs3beThF571ehuny/mGz0r2LszdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bvzMhuOSl6ehvlxQEGA8tzQo7cmhWNYLRwmeDS6+6ZM=;
	b=VbU6tEj8pMb4aJbLX7tF/tsL9abf7DuQAc0iy0lXAYt1+miFkUzB/7tBo55dL6mUtoGe
	 SXcuIbLpE56oSywg2SBhVNFOG5e1zEsy4XrrtdIFbieATOGKtzgW2jqoJL5M4VzBrttn7
	 6Gp2I6UFPPwtvfvjJOnPFqwvrxZMn17WEDTg1SOH8kGJY0Fh6IX5HKmRMCOKuQEU/7+2P
	 lGO7Gj8qUxGWZY0K6kvtMN9RBVMlr00sTZD94kJq0gt3YIc+hGsk/mO6SfVal5hoWwpc9
	 Q73vMfgLkDNIiRwB22al3eLzTqLKb1Iu5liBQvca9j2n2cyypF3mZ9doCRgPE47Sziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqs9f0yC;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA91606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 14:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA91606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqs9f0yC
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so37978075e9.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 06:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295648; x=1798900448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bvzMhuOSl6ehvlxQEGA8tzQo7cmhWNYLRwmeDS6+6ZM=;
        b=Hqs9f0yCyh1EZUInv9rtEcdWytFWiVmxdwIHGjVnmIN4qtFZB7Iz8J7oZkhh/818Q1
         OjT4mRXfw6k8tMsvHwhunBS9Id1F8NkU6dUbg+AqIrIr7U7T0DmxUtDtl1fHsOoSNr5w
         RMc5ztEutILNfY02Ay7lQj1JAOvzLBCHbH9hD8CLbK+7bJxGc0VcHqLnudVfTEXYQOkJ
         pKNgvqRsdS7VorEiEPAkoU1twCT1HSa4ErkDj81am0AJ3yh+WXkKi8SzSpOu0358jKpu
         s5xadyhhZpU56MAfwMSyNwP2oT5EDLg9o/F3qPR3qmukd8bb7KsubfW+Y/Xhtvyk+bpx
         wQ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295648; x=1798900448;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvzMhuOSl6ehvlxQEGA8tzQo7cmhWNYLRwmeDS6+6ZM=;
        b=rHIrViCK6R5NXQC2K20gfb0MVHvLfz/D/eI93I1Ollynpv6JFEvcwUylmBYb5VtXAo
         4cDr5nfi3uxHABp2AyOg/BxByjVgrmv8vzWWvOQLrDkRjR0bpI/jPfQua3iFkvmLjtaX
         flwDIgRw2Dovzl7q4XzO/TmzxIDoHzWMHAYRuRUqw/Ku22HT38ZEHyI9IPLhcv/PMOrS
         uLo1qYCBbx8O6mMCKJJD9Q2qZTtKXUSR9mm/ubRXtyF1z/XSt14jYcFJ2dJGJZE1aQnG
         3PvZxlEUI+wl/I2j3HhkKk+FF++KIcTabUdkZrm11Xx2tI9nWT5Zq20YwfRfNZWrhQdm
         ptoA==
X-Forwarded-Encrypted: i=1; AL+hErGz1B+hxfdfsevG5CMLP3P8sT0eBjLM9RAbQLqadQ7YpiZlmnNRPZ2GleJnqF+4tdLygUS9tG0XWjlkevpAsUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyOeOz5XMviaNUohD8/DW8kQTpPX7V5TIFMl1gO4jUbw7avRQd
	yghBkJadEyLxg078NGkO+XBitp8amoDiGDdfy8XAuJe0rX7GsphVhZ4B
X-Gm-Gg: AZFdTZc5W9OYtLQQ9H4WY8EdXzCkGpTdTHBgQskuGrv/qTAN4DTwkpbVD8wR5pZ0fIs
	YGhrL2oW/mIt0aBV4Wylh80fD0UpXAC8NXUuoEeOZRyBBJGhOaX3LTVgzf78jm8zLQFC6iMkYmI
	HveYD5Nf4qZPhLsp8228vWVNWw3SZmicx8P+l++IpXRKY7n+Fu/jnQr1NMsn582afDo33orui1J
	6c+eBFEqb6wGmDPZdkmYN+a5ZIUbjM3uX6h3xEmOVmVcD8fVmr3iNhXtorsUuqbC7KjQvTBeSk5
	knRERreI/HT94BgKzhRdc6Z5HDhE7pRuQCIp/r2FhvMyx74i6rO8X3EYbQxI0QkRc72fUlfa6T/
	1LCoyYlxZtIK8oOdJMZX2rCTMkT1P+qGf/0F0Q1WC6BWqg+XsikegKv2nNwWxpbVtg+DKJpPwYa
	QMfttkGIrOY416WkogwfXXhQ3WU+sSzoSMbNVVwp6hCubB2HLzDrCUzW9v+haz5jFMSDkcQgyvw
	vPu8SEAOnZ6yyQyJ6a++05an+cGsuMOG4QdDzHlpIsHC5v/UTWH1EUeMAbEkoU1sPID1jCTs0fj
	IOl1bNjmBtd7i1AYpDZ9oDM5TF4yMl7SwFgrgvKIJOyydie84wqL8x24xiiJYDMTndoNRnYZ9OE
	KIyd81Twti4mndzJuevqjr/7jRWrRBzBKnDKc
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr254009605e9.8.1798295648313;
        Sat, 26 Dec 2026 06:34:08 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm49135186f8f.17.2026.12.26.06.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:34:07 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>
Cc: Jordan Rife <jordan@jrife.io>,
	Yonghong Song <yonghong.song@linux.dev>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 0/2] bpf, sockmap: Don't repeat elements in the sockhash iterator
Date: Sat, 26 Dec 2026 14:33:39 +0000
Message-ID: <20261226143342.277184-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

The sockhash iterator starts a bucket again when a read() ends inside that
bucket. User space gets some elements twice, or never reaches the end.

Patch 1 makes the iterator resume from the next key. Patch 2 adds a test.

Jordan Rife described the bug in an RFC that reworks the iterator to hold
the socket lock [1]. This series only fixes how the iterator resumes, so
that the fix can be backported.

[1] https://lore.kernel.org/bpf/20250909170011.239356-3-jordan@jrife.io/

Aaron Lloyd (2):
  bpf, sockmap: Fix sockhash iterator resuming inside a bucket
  selftests/bpf: Test resuming the sockhash iterator inside a bucket

 net/core/sock_map.c                           | 22 +++++-
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 70 +++++++++++++++++++
 .../selftests/bpf/progs/bpf_iter_sockmap.c    | 10 +++
 3 files changed, 100 insertions(+), 2 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

