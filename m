Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109374;
	b=0LeKUVEuH/dePEEYXUlVu5DyXL6PRrvQ/hdF3/s8Ei8Yq9W9999dm6vL3fFgPmVLm7UN
	 /9xlx61Fk85hVlLgqmnQ0eqOIBUdd/bUKfV02TB1trE3YaPYBWcteOJUWjmo6CUfvcdxe
	 cPrRk1R3J9UfKys4DPVazUvmLa/0cc1IfWZgaYjOw9R+ThVVPoOrb1ZRlhAxKveIIu/XM
	 nLBY4rBqRB0oz4W5Nk2c+uzBdqhl0hH4tm5oeXVRFEOIFsG5zquO01sMTZSqAYHhqLX59
	 Xhol/Dg1E7GscttosNoZkSOWUIfoVztwl+0kwBpuHR+gyUD0dAxIbkXOZ0qnqjT7d+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
	b=Su79SDPeGNNO+XK2f5wvSChsAIxr4n0TYIvrkRywpa7oeMOzeAqRG827g0o7TzhS/OF8
	 S673Jt2OgaMxtirtF5qKpu6jkrsDCaPjB0aJzT851U6jhwXLL6yapzhyPYxPLOV0SNPbY
	 WinYjHH17lkILDDa8TsZXGv+Z/SxXUDiHMDnv9tKRgHQFWYD3STtfiTb4lh9PrpsADX8d
	 aiWbibmBoVq1uGt53diEnKGpT3epg1e05rNTBvHQ0E7gzZmZSdXiquyrzx6Uf4vcIFqmd
	 HbNCAxyQZ2B3WatBYXcuqOkfmXqSvz8A6QkB2fnaMiRaD91W1u9iZ6Hd3vdOfIzdgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlnUWmz4;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9590F606A69F
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 07:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9590F606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlnUWmz4
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c408e21e8acso152456866b.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 23:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109372; x=1796714172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
        b=wlnUWmz48yNi6CX9g8kUblkkfPak4hcasgEG3r5ZSfh+/ewu4PsBD0R0wjSs0/VIoa
         8vpomULVoLjjcjlo6b3RdCxHJUvN2GKtfWwclq1VZfzxa0IaNkijbrJR7hRXW2y1+JkJ
         G4KhM14j8vmVYJ13lmWjsj+jamLWighlkOrOzvyNwk5p2u1SN49yKRB1wdne+rf3oBsY
         KctLxrJ5mklynJen5lInOqAvs4RJZLXRFNvL7wtdSDeCqVW3dA0SKF75A7w3V+q4p0Gj
         W9+KvI3Xiu5cNrh9b9zw331fPs4oB4zRkYPAr6sjNhNQK+as9NqvMFmRLHWBj0/WDxjw
         I30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109372; x=1796714172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
        b=c54ZxHkm7H/dozTGbg3ssUsi7SwRqZM6r1ioOwmYWea+B9hMEHdZERPB8n4T9F60kM
         mdqlWBc0tHXnO426XUD+pJKc/slQVhC4HTUg7RqlrZJnYa6WlIDWUSG3xS1mbFQRFTHG
         nAUO/yd9kGvAu7NPCkF4vDI0Zue8ma2XBoSCKyLB40cCZj2CDxyjONttTlHWnr9X5DAi
         GiiKV5Z0cv+esRBZV+R8+gpTZSJiBT4IHyhoNGQSG8KM4XNMk4M0Tf9ap67VUpP4FRI9
         5mFh7H/LOBkstGRD1kDwDMy+a7eTwu96zEYFhCJW+vsPUQCnyQrZx2LddE2bPCt6+soB
         P6vg==
X-Forwarded-Encrypted: i=1; AL+hErGC785awK4zzvMuKldxfvL5DUh1yKN+wzDLKOjSVvmXpIp6DmxLCvFrAyzgxJ4uWJ8fKQXbwtZHsHtPtq/4XfA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WZwT1+Y5N6vl/NQg+OHq0OFo4rEh4bytCx3J28vA1/A1KJt1S
	LNeTlDHOFwA13F5Of5bGHA0XaaPYORwEGCL+AyHJemwRTdsI+xkaAoiv
X-Gm-Gg: AZFdTZf4X5QziqNc+RLJfuvWCNw2N6wBtl7badwJYpzNxXkvxuqZcMiDNGTEg5rhYZw
	/+cnaDRd5SWapbClzbj6w2fA5C5LEBYUdeIdQgjGDjz61+5HbK17Qpg1BcxsuJeJXxG84fibgBg
	AA0Pc4smw3POhjkqcm2tY02vqtuIpoi8YAGh7F1xB3WdU4cUq3Lx6UvBGWRnl6xmGYie2rNupSs
	JO9PEqKUF9HyBd+jSwUIWS7ZmkBFr7DuzZfd+rBuYc4ZUdepwSXc8y8MXEaBvS+FRnOM0Rtibpj
	HZLwQG2dYSs+9oCoKGYH8TVr/y7WHdl71jmEodX08/8Lcn/Pd6s/X4EQ7sbvqMxPw3GzB6HZE/Z
	2dq4xug3XTMEUjZcnjSVNDXYeraDdv1PWEba/VZF6zMx+hTcIkCYSYFSI/wuqxoNupjCNh7a3iO
	3pjw4DXILTxMVsll1IgYuG8eKDxe8eO+A5llKsJd2NAd86GLWkhYHUy6XTvdh4kDLA+1JMiB1AZ
	yAY8fgISDXjaj2QAzagbcjPpQLeuKVeLz2JDx9uqapDh+ob5u1jKeswEZOLLckCD6jqwBIY0czV
	Hp8PYchosed/alwJ8zGo3k1oWmpkTYhzWrrHAymrBvZdHP8CiFXujANJkolvCGg2iiNJbpjI8g=
	=
X-Received: by 2002:a17:906:ad93:b0:c41:8e21:4d62 with SMTP id a640c23a62f3a-c513a4391ffmr2495745566b.1.1796109371847;
        Mon, 30 Nov 2026 23:16:11 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b030ed9sm1248376466b.86.2026.11.30.23.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:16:11 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: willemb@google.com,
	tianyi@cloudflare.com
Cc: hangbin.liu@linux.dev,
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
	emmaonana18@gmail.com
Subject: Re: [PATCH net-next v7 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:16:02 +0100
Message-ID: <20261201071602.7924-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.18c9c8b6e72e4@google.com>
References: <willemb.18c9c8b6e72e4@google.com>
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

On Sun, 29 Nov 2026 09:42:56 -0500 Willem de Bruijn wrote:
> This no longer applies cleanly to current net-next due to recent
> changes in tools/testing/selftests/net/veth.sh; please rebase and
> resend while retaining the existing Reviewed-by and Tested-by tags.

Done in v8.
https://lore.kernel.org/all/20261201071206.7311-1-emmaonana18@gmail.com/

Thanks,
Omokefe
