Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275442;
	b=qEC2eecCwLXunZEq20EgzY9UFMyMeoqSyLcbGfUTQYXQaFdFFi+n0MLvlZk66T6x8U6G
	 mTE90zx12DAcJBFoWxPiI0aEC/BdgdKuoNxmNcovvmk6j7EwKKhsox6COC2MrhZNS10vY
	 cqpv/G2c4s8qStIjqmpEpfipSYsN9sK620taXI+PpSG4MPIbhnP5MXlMXIcP9AxOMYHxQ
	 c1/TTWuupP0XS1irm8Nk9n/+7wRz2paEccqOs5OkRtdzKZfAQOWj1Gd16f/yfFXQV5DfS
	 fGrhOCEHJej0CoHvgJTRI36zmr+uAGoLGaEcyMudsSIgSNqQPA3nbcby6Uct3urn9fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dyv8tQq+eceT/9T9eouauxPI2sYni7g9tN2m7Ql8XGQ=;
	b=X+ODppjwRgglia2aHQkr7chx2T3WP72+6lO7Z4QuT7Ni5F1uUNZ+1i4YLN9JVbU67kFD
	 5tPp8mbdvNjNdGMzi/WWl4AJQhH1QoXObK0NxqnHjdEvSr5V4BfafgKusC3XV13XanuDv
	 BhMZE4PdV+2xHgByWs1m2eEdIu0au0MJcQpgY4IlhkUTZV9m4/06mPF5MignDQXVAluih
	 6yx5I96meyNfPom+U+7sLnsv+KMRWxAdNRVtdn9JqfgmmhHRpoWhuARGtu+pmTIONxkRI
	 ly1sPGWtEhpCBEc5iBXDPrycVxIzXkjtrgzJa55kGBKePEZvVynmfApAzcJnuu3LVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/383/dz";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D711F606A68D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 19:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D711F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/383/dz
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1652091b3a.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275441; x=1797880241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dyv8tQq+eceT/9T9eouauxPI2sYni7g9tN2m7Ql8XGQ=;
        b=W/383/dzcNy01qD+ZOGo7D3580OZ9IY4Yq/6esIb916WVdnJLWvony+lvz6PIabm5w
         PhDHYukAxDLIaoBOa6O3mqeLWqYJj6LKMpO2JP7TXstLOYAuCTJGlsmZuvQWQaFlAURO
         /tgCtrPr/8ewdiiadpOk9FpGGrJUL5yLI3XEQwOnpIZYO8O7Ype8OyFiUV1sug/26BT5
         qnJw8JtByUVnbo1nwZqEXkwPv0S8bZ8UWmb3QjQYdjpFHM6lHEGuFqmiDIbrwurRCEwD
         1cfWscJL9FZfBi4IMODQlIAEkUYZM1uPzZbh+DHVxMiJGTFY29J8gW01189OlywPGJWg
         TLZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275441; x=1797880241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dyv8tQq+eceT/9T9eouauxPI2sYni7g9tN2m7Ql8XGQ=;
        b=ETLT3ysgTv4NQSCf/5WtmhuX4fbsoqJXwSZTELFWqRajP7eRmyjlqDAs1m6cQSoquE
         3nHwM7IzGbJPI9F7yjnlvlRLc8+Jo5v/3daAY9wkHZ0M1H9la5QHGyt5SAVwfVLg8YGE
         v4WS4IyzsEIEpMckEoam+h7oX3fo4DFQs20crQ2aaUlXJJWRj44xHWx7MY6AhnSSU1bI
         8KsBZ3YQUAVPIZfj6drZOz6nk4D+GGuDbqSHV7CvSQ2WeL4RZsw0bXOyE42BNrM2wmVI
         xHAgtV3b0hBka8QrKeoJNwHoGxJ07RS6RRIFGNNdq/UGwu0w4s1u/LXEO7mieS8Zfr8j
         qXmA==
X-Forwarded-Encrypted: i=1; AL+hErEDzvCdIvINPIm+KCRf9w+yZMdZlbg1Mjec1LbtSeSu4mxQw27HDYbo5/FCeg2Wfg7oHFJg+EL0/frhCC4Ac8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnqrVyY8CFyEXlySXlrFTN5ayfPA8YeHhhHXRLCR/hNqcYDViX
	A7FfA5i041vYB3991Z+SZuaXFyRwdmSgdxwBAPWOLj+JAy0BuH+V89q9
X-Gm-Gg: AZFdTZcpziJOKNpybgb2KGlpyYh1SFMrU4a+GW9tyGorpRIuvJDpFedHFQnynObC3Yq
	oukVYMD5DuizLJ4//xbqWpv06DxBshIcKjwSqjpDWtZx97L3VdsOoGw/7vYFxkluvwxl/Bd+M1C
	RYc5iurhGUEfe3ibkZka4Xzo4YUltw4GTGzmHmVMWxQet8jc8ALpIi75y/cct0t1Go2vPW0yhYd
	vslqK6CUTGHwqdTqcTwnbf1jP+XDk2FMLGSxor7a36HX9Zq/xNZWVOcqkD7stF02zpMYTWBpQ+C
	SUQ+fdi4E/eNyOYVGUOHZsL2uXbw79g8vTOk6KBWr2IjVWWwicqa0Dy+7Z+LOSlAO3RK2ulV+JT
	g8CUy7V0So2jBvW9f8srtTNs0frLfm/Bd6ywsRZhNDWuZmF003WiG7wFkTg676ZGO7I5v9+iBTA
	yOvxwFHCCiKqAw00wcyM7Yk6XCX/6KFpF3vXcxWHERF+gMx34uZd63i6FMmpGCdH8mOuxeDvceE
	EmFSETEOlTHkA7WFLPO0IHyWFHXyAKsFVYgQHNt3hpVRcw0Lj2dMQxGqgQ6mEqsLdjKRZe2cdyA
	dOwQQ3EJzwL+vJKRLOi3skzQbf2tU/H6WHShTt2IICTq9gb2vusbKHlOQ8Kqj458p6Ge7CID+CG
	soHNwhFqLq7Ga3InxE7xKtkF/T7kiqQ==
X-Received: by 2002:a05:6a00:32cb:b0:8e0:467b:9b28 with SMTP id d2e1a72fcca58-8e9eaabbb6fmr5258046b3a.29.1797275441095;
        Mon, 14 Dec 2026 11:10:41 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:86e6:5008:374c:ddd9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea89b082bbsm3984327b3a.29.2026.12.14.11.10.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:10:40 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: ast@fiberby.net,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	edumazet@kernel.org,
	hemendranaik@gmail.com,
	horms@kernel.org,
	j.koeppeler@tu-berlin.de,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	tahiliani@nitk.edu.in,
	toke@redhat.com,
	vishy0777@gmail.com
Subject: Re: [PATCH net-next v11 4/4] Documentation/netlink/specs: tc: describe fq_pie per-flow class stats
Date: Tue, 15 Dec 2026 00:40:32 +0530
Message-Id: <20261214191032.11152-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179649826362.3148.7609035964951816843@kernel.org>
References: <179649826362.3148.7609035964951816843@kernel.org>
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

Hi,

Please find our reply to the review comment below.

> Could _decode_struct() stop at the end of the available data, or could
> the spec stay decodable for the legacy 36-byte layout in some other way?

Documentation/netlink/specs/tc.yaml tracks the current in-tree UAPI, so
tc-fq-pie-xstats needs to match the updated struct from this series.
Handling shorter payloads from older kernels is a general pyynl
_decode_struct() limitation (as seen with tc-fq-qd-stats as well) and
is orthogonal to this change, so it does not need to be addressed in
this series; if desired, that can be fixed in a separate patch series.

Thanks,
Hemendra
