Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2312.1797529454112594838
 for <meta-ti@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 09:44:15 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 1D1AF40B05;
	Thu, 17 Dec 2026 17:44:13 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id jfgFV8tlGFd5; Thu, 17 Dec 2026 17:44:13 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id D363B407E5;
	Thu, 17 Dec 2026 17:44:10 +0000 (UTC)
Received: by mail.denix.org (Postfix, from userid 1000)
	id F1894165285; Thu, 17 Dec 2026 12:44:09 -0500 (EST)
Date: Thu, 17 Dec 2026 12:44:09 -0500
From: Denys Dmytriyenko <denis@denix.org>
To: rs@ti.com
Cc: reatmon@ti.com, meta-ti@lists.yoctoproject.org
Subject: Re: [meta-ti][master/wrynose][PATCH] ti-sgx-ddk-um: force hardware
 sync for gl
Message-ID: <20261217174409.GP6542@denix.org>
References: <20261211173030.3752995-2-rs@ti.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211173030.3752995-2-rs@ti.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 17:44:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20653

On Fri, Dec 11, 2026 at 11:30:31AM -0600, rs@ti.com wrote:
> From: Randolph Sapp <rs@ti.com>
> 
> Fix the spurious hardware recovery issue. This should be the last of the
> known issues with this porting effort.
> 
> There are still pixel format negotiation issues with tilcdc and omapdrm,
> but these seem to be applications failing to query and limit render
> buffer formats based on display buffer formats. Performance problems
> with Weston 15 are actually related to invalid vblank timing information
> on these legacy display controllers.
> 
> This concludes my SGX work for this year. Unless I magically get more time.
> Final results are a ~15% performance improvement (platform dependent) and a 1%
> EGL conformance improvement. No known regressions at this time.
> 
> Signed-off-by: Randolph Sapp <rs@ti.com>
> ---
>  .../powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb                | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
> index 98ffc2cb61af..87e8fef27f43 100644
> --- a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
> +++ b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
> @@ -13,7 +13,7 @@ BRANCH = "${PV}/mesa/glibc-2.35"
>  SRC_URI = " \
>      git://git.ti.com/git/graphics/omap5-sgx-ddk-um-linux.git;protocol=https;branch=${BRANCH} \

Unlike ti-img-rogue-umlibs, this repo doesn't appear to be mirrored to 
https://github.com/TexasInstruments/

Since all other existing mirrors or local snapshots are now outdated due 
to this change, and git.ti.com having issues serving git repos externally, 
nobody can build for SGX platforms.

In reality, there are other repos (like wilink, etc.) that are used in 
the build and not mirrored to github, but those haven't changed in a 
while and local snapshots still work for those who keep them...


>  "
> -SRCREV = "28394219309a381612c49d94d9cb1bd85fd23b10"
> +SRCREV = "6bb4ff4941cb6e8c7d9efa2789cd409b3adc4c81"
>  
>  INITSCRIPT_NAME = "rc.pvr"
>  INITSCRIPT_PARAMS = "defaults 8"
> -- 
> 2.56.1
