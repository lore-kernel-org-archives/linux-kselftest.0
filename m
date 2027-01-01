Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843829;
	b=xn5HfQiIpz3n3oznHFnJNKdJ7RHasu9eexQe+iga3Oj1h8teiHpk/zx8r2KZzkpXO06s
	 yTDQo1LzAXQm80xVA9HVsVFTLCIpkGsM6i/JiqL6xMa4mscsmOccdGhpxwlvJZgkKCzUw
	 QLJ52JVk6DOPgkwyD20IvUhWoKgnqF2VPwUFe5+Cpu04DtF/QKel/xIcLF77ErZnlcSAx
	 hIWTJ4LnfJbqi4uSL9dufha6zCtXMrRHkTMBz2B15swm2BSe0f9BjKorcuqguzYzCpSa/
	 6OiuE95AFVJSSzhDRJkyebVoItWZRyKTwbl1uskq9vV+upaCMEp5X/GMl6ojUnmU2VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZNrML34KuCLPBuVNAspjZuWW+GepD2nwxBnwJ7/3K1g=;
	b=3T/sEhh5Yzds8PhIn/lhd+Md8nHnf+Hh2VvzwSrTPj0nm50TM+XFVATC8rOKN0SvMO7s
	 UNnEzWITdn4pP9FlpvZ+BwNbsFNUSSlLBuEiouzGI+Do9kr81grL/4MqluzN+ucKvO9PM
	 8xkoa5RwhBGTUUQVh6wLcTGqRIwW8189iIU168YwxkopodjyNlJ9vtQWUdexerwzosJ7E
	 admKIdOFekxcs8iqEMGaqfcaZUtwskE4DvCm0MsrXF5X+19XrrzRo1PVCTbViybvZ/Nbj
	 JFHOvh0HlLFl7xfW4UzBZgwa3CgiUspqC91cwTO9Ji15URxJDGJVgeRDeDHm1g7U3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lance0.com;
	spf=none smtp.mailfrom=lance0.com;
	dkim=pass header.d=lance0-com.20260707.gappssmtp.com header.i=@lance0-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O6tjpFt4;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8687E606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 22:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8687E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lance0.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=lance0.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lance0-com.20260707.gappssmtp.com header.i=@lance0-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O6tjpFt4
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-930c0f9c1b1so1228537385a.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 14:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lance0-com.20260707.gappssmtp.com; s=20260707; t=1798843827; x=1799448627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZNrML34KuCLPBuVNAspjZuWW+GepD2nwxBnwJ7/3K1g=;
        b=O6tjpFt4L8rHRgt20DUhtAMFaYa0Em0Bp20rJqBreTY9XKwduyoHgHBxvCVIxdH8so
         cK4UtdCa1po5a/yEGZNu26JU9ypEMe8TKC4cTWHIxlsOI6o2zIMQuCh/kzPanzo2sgIO
         LEJo7ZTJdUK4B9WQV3p2RcKQ249CkGiQyR+e60/vbwfmRZh0OAyQHp8XwsdvM9KvXuxW
         FZbA6GsEvLKFvEbrcKGyqWzaUOU/u33wZX/N7tQ7V22wxSRDcttgiguG0B+sgFEy1Dlz
         7ZOLkyt1oklM92d8tpg1qdsieo3S8ziDWJksfk7s+Jp00iQv9iRvrJL7bM4S1SUk0hs1
         isqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843827; x=1799448627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZNrML34KuCLPBuVNAspjZuWW+GepD2nwxBnwJ7/3K1g=;
        b=rycqR3/6f1dmf8rHo9APqJ6v51s9nY8/KV/hkCU8MkfF47SYR19orgeyPGqBhomotu
         boO0GcjZ01q27bzqS0i2CCHmflgTDzhadw/zt6OXL5B8vK05Z0iu2Um5Et5DQpJxc+tu
         n0Tkrn9UQ3otAU9O9S6Re9Jx5LrjHTW7+7ock1yUywx8eBrMyAFvvKaf/R3lTdfEgMXk
         aUWgPzFZoBicgjFn9XIyAHVBc6kc9HYDd8u1cLrJCcVW2897aKKwGzA0PecTA8wy69WA
         2OIQ7iV9zB/7UAyTnV69vunCbvlqTq1mxdGlImBxITQk18dRquY3rAYVnJpHhGqvDLjC
         VPqQ==
X-Gm-Message-State: AB4q+uFrUTPhIMnwtg2K6+bv/VRDpUkJ9kwz+//hdpy30Se6NDa7Z282
	T1Nzxu0Y0Fdq3RJge1YcVUCTqqqb0kHeYt+t6/Ll8fi/vGKaR1xwqCMn37E2xtKFrnKy
X-Gm-Gg: AZFdTZefdYKhDJPUXXT3C36qnEGWCnt6atFHuIfbidKuSP1bMtfJmmlKbq/a1SVrtYX
	VtmaLS3DBHcPJ+C4ccMZmk7DzC3HdKZIEi+4654xODnU6iLE19EmWFTEKk298A2ijZLEMzm+vJy
	gny3DGmDDvAjCXwF/PVSvHNwbelFlL57Vb0XGOe2SRyIuti8JYoPlvoRerRfu/5zgHcopMaWVts
	T0XlcWyFnNPSL1mGGiwMkafSyccJE/v1fz5R9ujUQo3oYwPvuiIXSXll6r6NgaG00w2NQL9A2mP
	j4Na8entnKGEiNvIplYR133gbxkRQ27o9yM11hqDDsUOQeHEMXGMsFrluncp087rdT69syYqdCU
	AQOcwBBz2VExlRG5YTtE5GbUykaK7HyB2TlBalUJvaCjF6wQbSvn0IkKT+f02jlhBfhjEJabxJv
	CmLw+fDlMIN6ZuTX7mFI6vNdBcTMV3E5VUskAzit28XKfuxNG3/qbGVgOFh4HklEpkAmEgZcEO+
	A1mKSwcrXFMocVqfLr4iIHFOoxCJcyQepn3zfdddzdkFNlQJLMifSzmBI7tGRz+xWPH9mtt4B9l
	8yAZej790KMW9kw7pbM+1tZcxt0GUqaXZphu5JYZ1BoPj/IkN3Mzyq1QYU69UAKhm6w5A+YKOsb
	gKrK8mmemb+YCfRmN
X-Received: by 2002:a05:620a:3727:b0:964:6068:a7af with SMTP id af79cd13be357-9646068a83amr3320367885a.29.1798843827400;
        Fri, 01 Jan 2027 14:50:27 -0800 (PST)
Received: from lancebox.tail9a75c6.ts.net ([2600:4040:2078:2800:3cb4:7811:fe6a:a57b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2953835185a.38.2027.01.01.14.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:50:27 -0800 (PST)
From: Lance Tuller <lance@lance0.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	mason@kernel.org,
	Lance Tuller <lance@lance0.com>
Subject: [PATCH net 0/2] ipv6: report route dumps that restarted
Date: Fri,  1 Jan 2027 17:50:10 -0500
Message-ID: <20270101225012.699827-1-lance@lance0.com>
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

An IPv6 route dump that restarts after a table change skips by count.
It can leave out routes that never changed, with error 0 and without
NLM_F_DUMP_INTR. Patch 1 sets the flag, patch 2 adds a test.

This reports the problem, it does not repair the dump. While routes
change all the time, every dump of a large table is marked: 200 of 200
in a VM, where 111 missed routes and 186 had duplicates. iproute2 then
prints a warning and exits with 0. FRR and BIRD ignore the flag on
NLMSG_DONE. libnl's nl_cache_refill() retries without a limit, as it
already does for links and addresses.

Resuming after the last prefix sent, as IPv4 does by key, would avoid
the loss and the flag, but is a larger change. Would you prefer that
for net-next?

Patch 1 touches the same lines as David's
https://lore.kernel.org/netdev/20261201174021.7211-6-dsahern@kernel.org/

AI tools helped prepare and test this series.

Lance Tuller (2):
  ipv6: mark restarted FIB dumps as interrupted
  selftests: net: check for silent omissions in IPv6 route dumps

 net/ipv4/fib_frontend.c                  |  2 +-
 net/ipv6/ip6_fib.c                       |  3 +-
 tools/testing/selftests/net/rtnetlink.py | 58 +++++++++++++++++++++++-
 3 files changed, 60 insertions(+), 3 deletions(-)


base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
