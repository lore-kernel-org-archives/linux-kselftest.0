Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625000;
	b=vhGBksAz1U/W/DZo1sdcDd808CKcqgwYhP0oBUNw3Zzt0pgQ7bg5YfD9Jkm8YBLP1GnT
	 ir0bGbXD9b4GsfNlRZwOaCKUo1/c9fpErg4cwxBtVle53J3m2tgVphF640jDTTxJgp4Iy
	 4M3vTWa3u13F9oad5zPhF8ze7Er/8h6q8mYGAIFdnmF6L0vJBYCC2a9dbyhQnU74hgNLN
	 QD2mCkgrLC2pC208STSkdw8Tvnshc3DF3d25TKIUvGKPyzCnGYcSkXB6YYCqvJd0Q/30b
	 1JrndEYq9lhIcOfltXw8tobZw5icC+u5mEHPUGxBcGCtV3Yzi0WDsKq5d6yjbVd7ywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625000;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=nOj5gttqUgF5MiEvpbba6QSm0ZhCuR7XJvEYXNTU6DY=;
	b=jNnhXpsiaeFpME5cj42uYras6Zg+AJdf0jCTSTp3fc8BN9uCfaaqdSSzS5Db6lnnS7iG
	 QfG/fkTc0M/ScWYuIXk/qxgyFzTl5jw9btDvJND4CLXoRmjUIEVPvJXZ/09Aq8Z9YVRqX
	 lFrpcGbPTEFCL6Gl0WDX1er9ks+5uiuT7bsmDrrDFsPxctzq5rd3VXIH7Nd2CPcpPgO0r
	 26YESGtyNXEKwXD9EXNQUoG1oJqjMPvIs4U1Bsc3koh/nFgvBtNHwNzIahRySnIwA1Fwg
	 48MlGjgs7e6kebWVxCU2Imr/FPLex6i4eUP51fvcxvGbGRA4g//1OgjPlyNLssC033A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1YZ7H9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FFA606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 20:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1YZ7H9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFCB61F000DC;
	Fri, 18 Dec 2026 20:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625000;
	bh=nOj5gttqUgF5MiEvpbba6QSm0ZhCuR7XJvEYXNTU6DY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=D1YZ7H9r5OnBAzkmKhEc8pQ9bg6Ncge6kZjbVSJn6roOgiECLaQjRrvIDAE1jT7v+
	 mt4mnx1nOJxsKL0DvP+p7KQolEYpNksJgQPiz6UPccOWd/y29KSGBQs26UlzRcNbXl
	 0Gjg9UwtnkbUf4i301VRICR5nQvFK5Rv9FDzNZY2Q1jRcuI1dsjkQ8lwjw96/nplA1
	 qA6qI1RKAG1hg+N0TnZLeRkJYgClYTV0Do8q7uHuhV4l7cDchYiXd2f5FsoZ+HPHih
	 Wka5BVDuQSCDfeuuJ1dcRtypGIothI4Nw2TMoBcBhtra3hYOGRnQa16gQV9YMXPPDf
	 PH3yvurc2x7gQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 3DBE0F40068;
	Fri, 18 Dec 2026 15:16:39 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 15:16:39 -0500
X-ME-Sender: <xms:p5Qla6YFUXMLyHwCm_WP9Zo1CB8yE6O371rXDWgnzzvLQXfYiHICPw>
    <xme:p5Qla4NfKenOQOm1c69XHoKlJTzsFAw4bGKjyPfzLnChLIW2JxpM-q0XMwAZEC6_a
    kbvGRnn2QCBZ8aJeSqTz8SNLz8jLrSzmC4pcv4PHS7Ea0RtiPGo3L-->
X-ME-Proxy-Cause: dmFkZTE1Oufj2MMGW2mD47ghEqJgUTuSnqx103InxA5wIPmyjqAp6G+dG1egnqNX/s6Mjc
    J4WQ9AUXmEKUxd+1k/aJiRzDPRlSPKKG0rnkFp1t2BqrDweG5tgwrl9FSdNKRgaustbrdf
    cU1eh2gGQTjOFR9K2Tj0wuOJF1M4AEhHx8C6o5yqt6/5z41oCKNZvq9iB5x51eSGInAg8+
    RzPAr4jjcQnhcoO/vvKrdn0C/WJKedSLFL0srx6CxCC0Bi8lZp4K+Hqt+/XsWpgYd0DQCH
    5e47jS9Bf2VT1M5jsIAFB6sTxsbXSbE4Zt6pMRLGD81hWzgGeQDlTiRHBizpv7kh2Iv0IZ
    DbiktuLkF7DU/lZqBbVBKhRdTd7S/Ua3xc4c8AEjj7msW1lUG5S/bgA8ohbXp4SP3Drcqu
    u/QB/8u8YLAQQKNGQxMHFFEEAOvf6xpwnhaFnsq+UJ3FUEOXi1t8zcvtCV+wt/gIHnSOhQ
    HAdMShiSmae7e+Rdv7XodfRNhS0iebL68ZZM28ZhzIlNIP7ajpWo5c6oAEaZtZQdxwZ3Av
    kfp4+u+X/EZQ5tBQWdMkeF3hxJQ+1/3VEyjDGxWFpPhE35KwZ+N9izau+Rqi6yrYBdDS7v
    WBf4kqhYOqtUQOhYtWU5GRU5gOcNEvZMmvH7UosHDRU/sWZb2FczAkgIr8dg
X-ME-Proxy: <xmx:p5Qla4evtDejI0Fk_ZSuOHcSlQgY9uQhl4sdUPHvv7S4JeWuNDv6yg>
    <xmx:p5Qla14_vGMr0X2UhNnfgRwSn9pD_15ZStjaoSqJiJ8gU78FzsveIw>
    <xmx:p5Qla19wMrcJm5fD5gzX8u_JZt8_AXWIZmDVyJQeFBUGxbnLwOmI1A>
    <xmx:p5Qla3EKIaceSPgxg4jQz0lMRIAB39osm4cRPAY_SDcIG-TaZdsKjg>
    <xmx:p5Qla6VvoU9a0v5gAUQJuByD2mnQZSRU6GYtVDrgKWJvVu_KeFL5kXpK>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 19FD6780070; Fri, 18 Dec 2026 15:16:39 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A39giDi_jrwo
Date: Fri, 18 Dec 2026 15:16:18 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <bed8fffb-a06e-4d70-b550-940f2f050362@slotpi15m67>
In-Reply-To: <20261218-delegts-wt-v4-5-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
 <20261218-delegts-wt-v4-5-850eb03f1667@kernel.org>
Subject: Re: [PATCH v4 05/13] nfsd: hold freeze protection while revoking each state
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

> Holding freeze protection while revoking also lets a delegation's
> timestamps be finalized normally, instead of being skipped with a notice
> because the filesystem is frozen. Finalizing uses the revoker's freeze
> protection rather than taking it again.

On an overlayfs export, the walk protects only the overlay superblock, so
can't ovl_setattr() still wait in ovl_want_write() for a frozen upper
filesystem while nfsd_mutex is held? That wait isn't a regression, but
either finalizing should be skipped on stacked filesystems or the commit
message should exclude them.

There seem to be a lot of janky corner cases for overlayfs exports.


> Fixes: 39657c740644 ("nfsd: allow open state ids to be revoked and then freed")

Should this tag be d0424066fcd2 ("nfsd: check that server is running in
unlock_filesystem") instead? As of 39657c740644, write_unlock_fs() called
nfsd4_revoke_states() without holding nfsd_mutex.


> +	if (++*busy > REVOKE_BUSY_TRIES)
> +		return false;

When one stateid's st_mutex stays busy for about a second, the walk returns
-EBUSY without trying any of the stateids or clients after it. Can the
walk skip a busy stateid, revoke the rest, and then retry the ones it
skipped?


-- 
Chuck Lever
