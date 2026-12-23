Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011738;
	b=Fa9uOshYGWgq24+Mc/02Y2RT26DgXGdOwRj6CF2K1ZymfhSf49XBKvN0r7DtF3k8JmNz
	 fEds5mRel3iNd2Tb5ZB6SC6qnvwYH91U9ABDNhoNDEi4lkeE3eKLaqzmDuUXKlfZj07PJ
	 Ax8WI0oFbykssrUSqXTBu3WFh5r9M9WHBbOItKTU8cAaKL+H6J2ft1cF6IjSsDB7i1jry
	 2k+H3kmUuY7h88EXVLo59ge7P/Ae/kJW7OJsieUVS8RC9Cbbz/s3kfCrWN8CCcMqu6G8E
	 TAVLm/R0IJ3lwlJjFH66oojh/iQmkET6QgQvjMWjEA9MO8JlTBzhf8WSG5K/P4pSJKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ze9wKb2VKas6ffmcjmYUq6OL+RLrs22VEGaCYWaRW3w=;
	b=PXGT/n8kTPUJFKdmffJce/KMA87qGvgG7cs90SG7AHAxqahw5tI+iQzfnXHLOrRcodEd
	 RaTxaLqQYR4aQcLwaUA+SiWicPkLsdHcf5x5aYxIP05t11R6e8wMeJdC6XwFUbSdYh141
	 qXkJZqEYuVELL+QcTH/eM/jX6qrwQoHIr/NfF/6xVdj81inIqht0W8QhAvVRyNPSvBEqi
	 ElpNqS0kKfLbGHEZFGJO46UD7oTdTkbG/SZcyzP7rmNUbIBxYJRJ/n+7eIWVRUGPUFBt1
	 TpkA1pzn3Teqe1Aq7o7B1aN+8okTeQuNqoqFKH+phXMoijM4xEWE4B6LFzuQFaFCFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PDB/NBCN";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C79D606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 07:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C79D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDB/NBCN
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so1899509c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 23:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011738; x=1798616538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ze9wKb2VKas6ffmcjmYUq6OL+RLrs22VEGaCYWaRW3w=;
        b=PDB/NBCNbcEYDISa0d+Inq4sMPjNSmMqcPCGWuhwG8Jsryf0OlUyf7Oxf8zWBLZ/qM
         +St90haX4lS0Cx5oN/cm9xJyZIDlPQMqTgtj+xoK5n5EClz5prJ5mjcyFZcnPp8GrzrI
         LB2sBmSml5Fuk3+xfJ5ftR0cgIIfjEd1TeoPVtqEWko2lNASlfrtiW0bnpM7zui/1Ssc
         H3hcXlU779VyHNlMgJgMG/5KyB+tCqx+mh4Fqdr1Vl24cDsYZvXFoPElxbms2BoYMgj9
         jbcxQJEFU2OiXEca57znE+cWYwKfiJmJdMA/3xWlKadYbG6d09mYTS4efeka6HjKxTza
         5HAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011738; x=1798616538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ze9wKb2VKas6ffmcjmYUq6OL+RLrs22VEGaCYWaRW3w=;
        b=rroQ2QzhaDB920h3xRe2QPQE0LIDZTzTlIHnbueeKlLIkPALKJTfrIglGyO7OaGwIb
         ZxbhhmEfOOyre8Gq9zT7OaZvnPRkEg3ea+XDaTRKQPARkS0FzXm/Kynf6qke/dtc0enI
         mncnF0IsiyoJCq0WHJLa9SbBqytj2u0Yq/rJR3Tuwz9PIiFp8vbAOcT+w7JGriisyBul
         fZrpW3u49Me7jI2s47Ir7H1rNsRfVExgfsegaKMzj7UZ1pDmdlKYg6uGPaWRrFUJoEb+
         DE8731PBuG10FwsGi+bdDA1DhoCtDOoiX+989lz9PrhPq4AdqASJIwuhDCx9KjysVlx+
         a+PA==
X-Forwarded-Encrypted: i=1; AL+hErEnb2GiuSHEvLiJ10L+7eezR3+Z5sEuYMDENfOZpuC9BITFtqBEfAEuW2A1GEs4hlHZajW7Og1W5bZB/DoTu88=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3SLnoEMtW72MrqJ58raeTDNO1fZYHXNSPCpTLO4sdiiYv2Qus
	eA10SgPg7sAA80YusHYoCaKYxxg0if6UNJEUkBL1qw671BV63k3LDxCM
X-Gm-Gg: AZFdTZcZ/FZtkF0k7jiGVThGydDVl7NCQoF7ue2Ab6LQQ3fpmiko55oJKNiPo5wXX3N
	DF3/zuI7l7uTr/vIDd8QCpVl+s11SRAjfwKfBiCquuYy9UyJCnoAeRdKeWT8flkAorMS+pVlrDF
	GQeo5jP4JLBIQS9zHGyGicv6SGKuBfyXlc2Bui503c8G++u+QDdFnCY2ZJ4d1C8voGfdyeFCkLJ
	QzX22BIG0729TtAtiGiOqICFTTllcnz73Mkaw0f8oyYPj8mkQerMcLJv+6eLPhfg8hTAzVsxfgw
	LE3ArptmDHjhgxi48fpjqiycbXCJO4S+Z8HvqEW1DclyJAlvOIp9m+VXTfbexwrez6grvNESjFp
	LcUx5MT9geOT5aOhUtXSsPGlBPEbdHWKqsXM5e6iSXsrvDmhmOwhbW1IRnbSfn6q1yLfOKQdPRh
	qpqwMmt4EH2Xpeh+fcDj1ixQcdk1bb5wKESyoAEpD1ePH/VDwHh/XebmB6ZnEj8NIIlaEEOvJb3
	WQ+x+kdsgg/uIPu4ZX1YLSSh038UoRzVdmZcnPhxH7RzWZ4TCRTkT5I7m0whlbcP5/sf0DWfivl
	scS+c9L7FLi/k0IAMLrjqpy4iHeKWKhpavHYOktXd3DJOBGbGk7iW692GA2YiwOoJkp37al+ScZ
	8RlSOaRz2dWhILJ+iqkiq+QDWFDQ9ogCa
X-Received: by 2002:a05:7022:281:20b0:1c3:4d6e:973f with SMTP id a92af1059eb24-1c9b5ed8760mr4071998c88.10.1798011737446;
        Tue, 22 Dec 2026 23:42:17 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm39509514c88.7.2026.12.22.23.42.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 23:42:16 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net v9 0/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Wed, 23 Dec 2026 15:42:01 +0800
Message-ID: <20261223074201.24400-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223073441.95146-1-wangliang.w@bytedance.com>
References: <20261223040634.68930-1-ilskdw@gmail.com> <20261223073441.95146-1-wangliang.w@bytedance.com>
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

Hi Wang Liang,

Thanks for testing the via cases and for holding v3. One series works
for me.

> We should validate the refill window and agree with the
> maintainers whether to address cache lifetime in this series or as a
> focused follow-up to the narrower migration fix.

You are right that v9 does not close that window: a transmit that copied
the old address before the reset can still cache the old route in a
later jiffy. vxlan_fdb_replace() has the same window, so it is not
specific to snooping. I would do it as a follow-up:

- v9 goes to net. It fixes the case where every move keeps the stale
  route, and it adds no allocation to the receive path.
- Your RCU replacement goes to net-next on top of it, once net-next is
  open, and covers vxlan_snoop() and vxlan_fdb_replace() together. A
  test that forces the interleaving would fit there. I am happy to
  review and test it.

> I can contribute the scoped
> interface migration, settled-notification, CPU/SKIP/DAD, and concurrent
> traffic checks.

Please do. My selftest already disables DAD and skips when the setup
fails, but it does not cover the other checks. Could you send them as a
patch on top of test_vxlan_snoop_move.sh? If v9 needs another version, I
can carry that patch in the series with you as the author.

If v9 looks right to you, a Reviewed-by or Tested-by would help.

Paolo, Jakub, does this split work for you?

(Adding Ido, whom I missed on Cc.)
